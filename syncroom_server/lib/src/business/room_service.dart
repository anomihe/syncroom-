import 'dart:math';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'notification_service.dart';
import 'permission_checker.dart';

/// Shared membership lookups, permission enforcement, and event broadcasting
/// for all room-related endpoints. Centralized here so every endpoint
/// enforces the same rules — see syncroom_master_prompt.md Section 19.
class RoomService {
  const RoomService();

  static const _notifications = NotificationService();
  static const _inviteCodeChars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

  String channelFor(UuidValue roomId) => 'room:$roomId';

  /// Redis-backed (via `session.caches.global`) key for the host's playback
  /// heartbeat — see syncroom_master_prompt.md Section 13.
  String playbackCacheKey(UuidValue roomId) => 'room:$roomId:playback';

  Future<AppUserProfile> requireProfile(Session session) async {
    final authUserId = session.authenticated!.authUserId;
    final profile = await AppUserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (profile == null) {
      throw ProfileNotFoundException(
        message: 'Complete onboarding before using rooms.',
      );
    }
    return profile;
  }

  Future<Room> requireRoom(Session session, UuidValue roomId) async {
    final room = await Room.db.findById(session, roomId);
    if (room == null) {
      throw RoomNotFoundException(message: 'Room not found.');
    }
    return room;
  }

  /// Loads the room and the caller's membership row. Throws if either the
  /// room or the membership doesn't exist.
  Future<(Room, RoomMember, AppUserProfile)> requireMembership(
    Session session,
    UuidValue roomId,
  ) async {
    final profile = await requireProfile(session);
    final room = await requireRoom(session, roomId);
    final member = await RoomMember.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(roomId) & t.userId.equals(profile.id!),
    );
    if (member == null) {
      throw NotRoomMemberException(message: 'Not a member of this room.');
    }
    return (room, member, profile);
  }

  /// Loads room + membership and throws [PermissionDeniedException] unless
  /// the caller is allowed to perform [action].
  Future<(Room, RoomMember, AppUserProfile)> requirePermission(
    Session session,
    UuidValue roomId,
    RoomAction action,
  ) async {
    final (room, member, profile) = await requireMembership(session, roomId);
    if (!const PermissionChecker().canPerformAction(member, room, action)) {
      throw PermissionDeniedException(
        message: 'You do not have permission to do that.',
      );
    }
    return (room, member, profile);
  }

  Future<void> broadcast(
    Session session,
    UuidValue roomId,
    RoomEvent event,
  ) async {
    await session.messages.postMessage(channelFor(roomId), event);
  }

  /// Inserts a chat row and broadcasts it. For system notices (join/leave),
  /// [userId] is still the user the notice is about — only the broadcast
  /// event's `fromUserId` is null, so clients don't attribute the notice to
  /// them as if they'd typed it.
  Future<ChatMessage> postChatMessage(
    Session session,
    UuidValue roomId, {
    required UuidValue userId,
    required String content,
    required ChatMessageType type,
  }) async {
    final message = await ChatMessage.db.insertRow(
      session,
      ChatMessage(roomId: roomId, userId: userId, content: content, type: type),
    );

    await broadcast(
      session,
      roomId,
      ChatMessageEvent(
        roomId: roomId,
        fromUserId: type == ChatMessageType.system ? null : userId,
        createdAt: DateTime.now(),
        messageId: message.id!,
        content: content,
        type: type,
        sentAt: message.sentAt,
      ),
    );

    return message;
  }

  Future<int> activeListenerCount(Session session, UuidValue roomId) async {
    return RoomMember.db.count(
      session,
      where: (t) =>
          t.roomId.equals(roomId) &
          t.presenceStatus.equals(MemberPresenceStatus.active),
    );
  }

  /// Flips a member to `away` when their event stream drops. Called from
  /// [RoomEndpoint.subscribe]'s close listener — a no-op if they already
  /// left deliberately or reconnected before this ran.
  Future<void> markMemberAway(
    Session session,
    UuidValue roomId,
    UuidValue userId,
  ) async {
    final member = await RoomMember.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(roomId) & t.userId.equals(userId),
    );
    if (member == null || member.presenceStatus != MemberPresenceStatus.active) {
      return;
    }

    await RoomMember.db.updateRow(
      session,
      member.copyWith(
        presenceStatus: MemberPresenceStatus.away,
        disconnectedAt: DateTime.now(),
      ),
    );
    await broadcast(
      session,
      roomId,
      PresenceAwayEvent(
        roomId: roomId,
        fromUserId: userId,
        createdAt: DateTime.now(),
      ),
    );
    await broadcastListenerCount(session, roomId);
  }

  /// Marks [member] as [MemberPresenceStatus.left] and runs the same side
  /// effects as a deliberate leave (host handoff/room end, listener count) —
  /// shared by [RoomEndpoint.leaveRoom] and the away-expiry future call, so
  /// a member who's been silently away for 2 hours is cleaned up exactly
  /// like one who tapped "leave" — see syncroom_master_prompt.md Section 13.
  Future<void> markMemberLeft(
    Session session,
    Room room,
    RoomMember member, {
    String? systemChatMessage,
  }) async {
    final roomId = room.id!;

    await RoomMember.db.updateRow(
      session,
      member.copyWith(
        presenceStatus: MemberPresenceStatus.left,
        leftAt: DateTime.now(),
      ),
    );

    await broadcast(
      session,
      roomId,
      PresenceLeaveEvent(
        roomId: roomId,
        fromUserId: member.userId,
        createdAt: DateTime.now(),
      ),
    );

    if (systemChatMessage != null) {
      await postChatMessage(
        session,
        roomId,
        userId: member.userId,
        content: systemChatMessage,
        type: ChatMessageType.system,
      );
    }

    if (member.role == MemberRole.host) {
      await _transferHostOrEndRoom(session, room);
    }

    await broadcastListenerCount(session, roomId);
  }

  Future<void> _transferHostOrEndRoom(Session session, Room room) async {
    final roomId = room.id!;
    final candidates = await RoomMember.db.find(
      session,
      where: (t) =>
          t.roomId.equals(roomId) &
          t.presenceStatus.equals(MemberPresenceStatus.active) &
          t.role.notEquals(MemberRole.host),
      orderBy: (t) => t.joinedAt,
      limit: 1,
    );

    if (candidates.isEmpty) {
      await Room.db.updateRow(
        session,
        room.copyWith(status: RoomStatus.ended, endedAt: DateTime.now()),
      );
      await broadcast(
        session,
        roomId,
        PresenceRoomEndedEvent(roomId: roomId, createdAt: DateTime.now()),
      );
      return;
    }

    final newHost = candidates.first;
    await RoomMember.db.updateRow(
      session,
      newHost.copyWith(role: MemberRole.host),
    );
    await Room.db.updateRow(session, room.copyWith(hostId: newHost.userId));
    await broadcast(
      session,
      roomId,
      PresenceHostChangedEvent(
        roomId: roomId,
        createdAt: DateTime.now(),
        newHostUserId: newHost.userId,
      ),
    );
    await _notifications.notify(
      session,
      userId: newHost.userId,
      type: NotificationType.hostTransferred,
      title: "You're now hosting",
      body: 'The previous host left "${room.name}" — it\'s yours now.',
    );
  }

  Future<void> broadcastListenerCount(
    Session session,
    UuidValue roomId,
  ) async {
    final count = await activeListenerCount(session, roomId);
    await broadcast(
      session,
      roomId,
      PresenceListenerCountEvent(
        roomId: roomId,
        createdAt: DateTime.now(),
        count: count,
      ),
    );
  }

  Future<String> generateUniqueInviteCode(Session session) async {
    final random = Random.secure();
    while (true) {
      final code = List.generate(
        6,
        (_) => _inviteCodeChars[random.nextInt(_inviteCodeChars.length)],
      ).join();
      final withPrefix = 'SYNC-$code';
      final existing = await Room.db.findFirstRow(
        session,
        where: (t) => t.inviteCode.equals(withPrefix),
      );
      if (existing == null) return withPrefix;
    }
  }
}
