import 'package:serverpod/serverpod.dart';

import '../business/room_service.dart';
import '../generated/protocol.dart';

/// Host-level room controls — changing the default permission set, per-member
/// overrides, roles, and force-mute. All host/co-host only; unlike
/// [PlaybackEndpoint]/[ChatEndpoint]/[QueueEndpoint], none of this is ever
/// delegable to a guest, so it's checked by role directly rather than
/// through [PermissionChecker].
class PermissionEndpoint extends Endpoint {
  static const _roomService = RoomService();

  @override
  bool get requireLogin => true;

  Future<void> updateRoomPermissions(
    Session session,
    UuidValue roomId,
    RoomPermissions permissions,
  ) async {
    final (room, _, profile) = await _requireHostOrCoHost(session, roomId);

    await Room.db.updateRow(session, room.copyWith(defaultPermissions: permissions));

    await _roomService.broadcast(
      session,
      roomId,
      PermissionRoomUpdateEvent(
        roomId: roomId,
        fromUserId: profile.id,
        createdAt: DateTime.now(),
        permissions: permissions,
      ),
    );
  }

  Future<void> updateMemberOverrides(
    Session session,
    UuidValue roomId,
    UuidValue targetUserId,
    Map<String, bool> overrides,
  ) async {
    final (_, _, profile) = await _requireHostOrCoHost(session, roomId);
    final target = await _requireTargetMember(session, roomId, targetUserId);

    await RoomMember.db.updateRow(session, target.copyWith(overridePermissions: overrides));

    await _roomService.broadcast(
      session,
      roomId,
      PermissionUserUpdateEvent(
        roomId: roomId,
        fromUserId: profile.id,
        createdAt: DateTime.now(),
        targetUserId: targetUserId,
        overrides: overrides,
      ),
    );
  }

  /// Host only — promoting/demoting co-hosts and DJs changes who else can
  /// grant permissions, so it isn't delegated to co-hosts.
  Future<void> changeRole(
    Session session,
    UuidValue roomId,
    UuidValue targetUserId,
    MemberRole newRole,
  ) async {
    final (_, member, profile) = await _roomService.requireMembership(session, roomId);
    if (member.role != MemberRole.host) {
      throw PermissionDeniedException(message: 'Only the host can change roles.');
    }
    final target = await _requireTargetMember(session, roomId, targetUserId);

    await RoomMember.db.updateRow(session, target.copyWith(role: newRole));

    await _roomService.broadcast(
      session,
      roomId,
      PermissionRoleChangeEvent(
        roomId: roomId,
        fromUserId: profile.id,
        createdAt: DateTime.now(),
        targetUserId: targetUserId,
        newRole: newRole,
      ),
    );
  }

  /// Host/co-host only. The host itself can't be kicked. Marks the member
  /// [MemberPresenceStatus.kicked] and broadcasts so their own client shows
  /// the "removed from this room" screen and everyone else's roster drops
  /// them — see syncroom_master_prompt.md's presence table.
  Future<void> kickMember(
    Session session,
    UuidValue roomId,
    UuidValue targetUserId,
  ) async {
    final (_, _, profile) = await _requireHostOrCoHost(session, roomId);
    final target = await _requireTargetMember(session, roomId, targetUserId);

    if (target.role == MemberRole.host) {
      throw PermissionDeniedException(message: 'The host cannot be removed.');
    }

    await RoomMember.db.updateRow(
      session,
      target.copyWith(
        presenceStatus: MemberPresenceStatus.kicked,
        leftAt: DateTime.now(),
      ),
    );

    await _roomService.broadcast(
      session,
      roomId,
      PresenceKickedEvent(
        roomId: roomId,
        fromUserId: profile.id,
        createdAt: DateTime.now(),
        kickedUserId: targetUserId,
      ),
    );
    await _roomService.broadcastListenerCount(session, roomId);
  }

  Future<void> forceMute(
    Session session,
    UuidValue roomId,
    UuidValue targetUserId,
  ) async {
    final (_, _, profile) = await _requireHostOrCoHost(session, roomId);
    final target = await _requireTargetMember(session, roomId, targetUserId);

    await RoomMember.db.updateRow(session, target.copyWith(isMuted: true));

    await _roomService.broadcast(
      session,
      roomId,
      PermissionForceMuteEvent(
        roomId: roomId,
        fromUserId: profile.id,
        createdAt: DateTime.now(),
        targetUserId: targetUserId,
      ),
    );
  }

  Future<(Room, RoomMember, AppUserProfile)> _requireHostOrCoHost(
    Session session,
    UuidValue roomId,
  ) async {
    final (room, member, profile) = await _roomService.requireMembership(session, roomId);
    if (member.role != MemberRole.host && member.role != MemberRole.coHost) {
      throw PermissionDeniedException(
        message: 'Only the host or co-host can do that.',
      );
    }
    return (room, member, profile);
  }

  Future<RoomMember> _requireTargetMember(
    Session session,
    UuidValue roomId,
    UuidValue targetUserId,
  ) async {
    final target = await RoomMember.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(roomId) & t.userId.equals(targetUserId),
    );
    if (target == null) {
      throw NotRoomMemberException(message: 'That user is not in this room.');
    }
    return target;
  }
}
