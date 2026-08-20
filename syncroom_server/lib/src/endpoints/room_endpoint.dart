import 'package:serverpod/serverpod.dart';

import '../business/feature_flags_service.dart';
import '../business/room_service.dart';
import '../generated/protocol.dart';

class RoomEndpoint extends Endpoint {
  static const _roomService = RoomService();

  @override
  bool get requireLogin => true;

  Future<Room> createRoom(
    Session session, {
    required String name,
    String? description,
    RoomType type = RoomType.private,
    int maxListeners = 0,
  }) async {
    final profile = await _roomService.requireProfile(session);
    final inviteCode = await _roomService.generateUniqueInviteCode(session);

    final room = await Room.db.insertRow(
      session,
      Room(
        name: name.trim(),
        description: description?.trim(),
        hostId: profile.id!,
        status: RoomStatus.active,
        type: type,
        maxListeners: maxListeners,
        defaultPermissions: RoomPermissions(),
        inviteCode: inviteCode,
      ),
    );

    await RoomMember.db.insertRow(
      session,
      RoomMember(
        roomId: room.id!,
        userId: profile.id!,
        role: MemberRole.host,
        isMuted: room.defaultPermissions.joinMuted,
        presenceStatus: MemberPresenceStatus.active,
      ),
    );

    return room;
  }

  Future<Room?> getRoom(Session session, UuidValue roomId) {
    return Room.db.findById(session, roomId);
  }

  Future<Room?> getRoomByInviteCode(Session session, String inviteCode) {
    return Room.db.findFirstRow(
      session,
      where: (t) => t.inviteCode.equals(inviteCode.trim().toUpperCase()),
    );
  }

  /// Rooms the caller has ever been a member of, most recently joined
  /// first — backs the "Your rooms" section of the home screen (see
  /// syncroom_master_prompt.md Section 17).
  Future<List<Room>> getMyRooms(Session session) async {
    final profile = await _roomService.requireProfile(session);

    final memberships = await RoomMember.db.find(
      session,
      where: (t) => t.userId.equals(profile.id!),
      orderBy: (t) => t.joinedAt,
      orderDescending: true,
      limit: 10,
    );
    if (memberships.isEmpty) return [];

    final roomsById = {
      for (final room in await Room.db.find(
        session,
        where: (t) => t.id.inSet(memberships.map((m) => m.roomId).toSet()),
      ))
        room.id: room,
    };

    return memberships.map((m) => roomsById[m.roomId]).whereType<Room>().toList();
  }

  /// Joins (or rejoins) a room. Idempotent — safe to call again after a
  /// disconnect to flip the member back to active.
  Future<RoomMember> joinRoom(Session session, UuidValue roomId) async {
    final profile = await _roomService.requireProfile(session);
    final room = await _roomService.requireRoom(session, roomId);

    if (room.status != RoomStatus.active) {
      throw RoomNotJoinableException(message: 'This room is not active.');
    }

    final existing = await RoomMember.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(roomId) & t.userId.equals(profile.id!),
    );

    // Provisioned, inactive at launch — see syncroom_master_prompt.md
    // Section 20. Only gates first-time joins; a rejoin after a disconnect
    // shouldn't re-charge someone who already paid to get in.
    if (existing == null &&
        room.isPaidRoom &&
        const FeatureFlagsService().paymentsEnabled) {
      final hasPaid = await RoomPayment.db.findFirstRow(
        session,
        where: (t) =>
            t.roomId.equals(roomId) &
            t.userId.equals(profile.id!) &
            t.status.equals(PaymentStatus.completed),
      );
      if (hasPaid == null) {
        throw PermissionDeniedException(
          message: 'Payment is required to join this room.',
        );
      }
    }

    final wasAlreadyActive = existing?.presenceStatus == MemberPresenceStatus.active;

    final RoomMember member;
    if (existing != null) {
      member = await RoomMember.db.updateRow(
        session,
        existing.copyWith(
          presenceStatus: MemberPresenceStatus.active,
          leftAt: null,
          disconnectedAt: null,
        ),
      );
    } else {
      final role = room.hostId == profile.id
          ? MemberRole.host
          : profile.authProvider == AuthProviderType.guest
          ? MemberRole.guest
          : MemberRole.listener;
      member = await RoomMember.db.insertRow(
        session,
        RoomMember(
          roomId: roomId,
          userId: profile.id!,
          role: role,
          isMuted: room.defaultPermissions.joinMuted,
          presenceStatus: MemberPresenceStatus.active,
        ),
      );
    }

    if (!wasAlreadyActive) {
      if (existing != null) {
        final wasAwayMs = existing.disconnectedAt != null
            ? DateTime.now().difference(existing.disconnectedAt!).inMilliseconds
            : 0;
        await _roomService.broadcast(
          session,
          roomId,
          PresenceRejoinEvent(
            roomId: roomId,
            fromUserId: profile.id,
            createdAt: DateTime.now(),
            wasAwayMs: wasAwayMs,
          ),
        );
      } else {
        await _roomService.broadcast(
          session,
          roomId,
          PresenceJoinEvent(
            roomId: roomId,
            fromUserId: profile.id,
            createdAt: DateTime.now(),
            role: member.role,
          ),
        );
        await _roomService.postChatMessage(
          session,
          roomId,
          userId: profile.id!,
          content: '${profile.displayName} joined',
          type: ChatMessageType.system,
        );
      }
      await _roomService.broadcastListenerCount(session, roomId);
    }

    return member;
  }

  /// Deliberate leave — distinct from a network disconnect, which is
  /// handled by [subscribe]'s cleanup instead.
  Future<void> leaveRoom(Session session, UuidValue roomId) async {
    final (room, member, profile) = await _roomService.requireMembership(
      session,
      roomId,
    );

    // The kicked client calls this on its own way out (autoDispose tearing
    // the room controller down) — don't let a routine leave clobber the
    // kicked status other clients already saw broadcast.
    if (member.presenceStatus == MemberPresenceStatus.kicked) return;

    await _roomService.markMemberLeft(
      session,
      room,
      member,
      systemChatMessage: '${profile.displayName} left',
    );
  }

  /// Host-only. Ends the room for everyone.
  Future<void> endRoom(Session session, UuidValue roomId) async {
    final (room, member, _) = await _roomService.requireMembership(
      session,
      roomId,
    );
    if (member.role != MemberRole.host) {
      throw PermissionDeniedException(
        message: 'Only the host can end the room.',
      );
    }

    await Room.db.updateRow(
      session,
      room.copyWith(status: RoomStatus.ended, endedAt: DateTime.now()),
    );
    await _roomService.broadcast(
      session,
      roomId,
      PresenceRoomEndedEvent(roomId: roomId, createdAt: DateTime.now()),
    );
  }

  /// Full state snapshot — call right after [subscribe] on first join, and
  /// again after any reconnect. See syncroom_master_prompt.md Section 13.
  Future<RoomSnapshot> getSnapshot(Session session, UuidValue roomId) async {
    final (room, _, _) = await _roomService.requireMembership(
      session,
      roomId,
    );

    final members = await RoomMember.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
    );
    final queue = await QueueItem.db.find(
      session,
      where: (t) => t.roomId.equals(roomId) & t.played.equals(false),
      orderBy: (t) => t.position,
    );
    final recentChat = await ChatMessage.db.find(
      session,
      where: (t) => t.roomId.equals(roomId) & t.isDeleted.equals(false),
      orderBy: (t) => t.sentAt,
      orderDescending: true,
      limit: 50,
    );

    final cachedPlayback = await session.caches.global.get<PlaybackState>(
      _roomService.playbackCacheKey(roomId),
    );

    final trackIds = {
      ...queue.map((q) => q.trackId),
      if (room.lastPlayedTrackId != null) room.lastPlayedTrackId!,
    };
    final tracks = trackIds.isEmpty
        ? <Track>[]
        : await Track.db.find(session, where: (t) => t.id.inSet(trackIds));

    return RoomSnapshot(
      room: room,
      members: members,
      queue: queue,
      tracks: tracks,
      recentChat: recentChat.reversed.toList(),
      playback: cachedPlayback,
    );
  }

  /// The room's live event stream. One call per client per room — kept open
  /// for the room's lifetime and shared with any other open `Stream<T>`
  /// endpoint calls over the same multiplexed connection.
  Stream<RoomEvent> subscribe(Session session, UuidValue roomId) async* {
    final (_, _, profile) = await _roomService.requireMembership(
      session,
      roomId,
    );

    session.addWillCloseListener((closingSession) async {
      await _roomService.markMemberAway(closingSession, roomId, profile.id!);
    });

    yield* session.messages.createStream<RoomEvent>(
      _roomService.channelFor(roomId),
    );
  }
}
