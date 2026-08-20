import 'package:serverpod/serverpod.dart';

import '../business/permission_checker.dart';
import '../business/room_service.dart';
import '../generated/protocol.dart';

/// Avatar-state signals only (mute glow, speaking glow, hand-raise queue).
/// Actual audio routing goes through Livekit directly, not through this
/// endpoint — see syncroom_master_prompt.md Section 11.
class VoiceUiEndpoint extends Endpoint {
  static const _roomService = RoomService();

  @override
  bool get requireLogin => true;

  Future<void> setMuted(Session session, UuidValue roomId, bool muted) async {
    final (room, member, profile) = await _roomService.requireMembership(session, roomId);

    if (!muted &&
        !const PermissionChecker().canPerformAction(member, room, RoomAction.voiceUnmute)) {
      throw PermissionDeniedException(message: 'You do not have permission to speak.');
    }

    await RoomMember.db.updateRow(session, member.copyWith(isMuted: muted));

    await _roomService.broadcast(
      session,
      roomId,
      muted
          ? VoiceMutedEvent(roomId: roomId, fromUserId: profile.id, createdAt: DateTime.now())
          : VoiceUnmutedEvent(roomId: roomId, fromUserId: profile.id, createdAt: DateTime.now()),
    );
  }

  /// Relayed from the client's Livekit speaker-detection callback.
  Future<void> setSpeaking(Session session, UuidValue roomId, bool isSpeaking) async {
    final (_, _, profile) = await _roomService.requireMembership(session, roomId);

    await _roomService.broadcast(
      session,
      roomId,
      VoiceSpeakingEvent(
        roomId: roomId,
        fromUserId: profile.id,
        createdAt: DateTime.now(),
        isSpeaking: isSpeaking,
      ),
    );
  }

  Future<void> raiseHand(Session session, UuidValue roomId) async {
    final (room, member, profile) = await _roomService.requireMembership(session, roomId);
    if (!const PermissionChecker().canPerformAction(member, room, RoomAction.handRaise)) {
      throw PermissionDeniedException(message: 'Hand raise is disabled in this room.');
    }

    await RoomMember.db.updateRow(session, member.copyWith(hasRaisedHand: true));

    await _roomService.broadcast(
      session,
      roomId,
      VoiceHandRaiseEvent(roomId: roomId, fromUserId: profile.id, createdAt: DateTime.now()),
    );
  }

  Future<void> approveSpeak(Session session, UuidValue roomId, UuidValue targetUserId) async {
    final (_, _, profile) = await _requireHostOrCoHost(session, roomId);
    final target = await _requireTargetMember(session, roomId, targetUserId);

    final overrides = Map<String, bool>.from(target.overridePermissions ?? {});
    overrides['guestsCanSpeak'] = true;
    await RoomMember.db.updateRow(
      session,
      target.copyWith(hasRaisedHand: false, overridePermissions: overrides),
    );

    await _roomService.broadcast(
      session,
      roomId,
      VoiceSpeakApprovedEvent(
        roomId: roomId,
        fromUserId: profile.id,
        createdAt: DateTime.now(),
        targetUserId: targetUserId,
      ),
    );
  }

  Future<void> denySpeak(Session session, UuidValue roomId, UuidValue targetUserId) async {
    final (_, _, profile) = await _requireHostOrCoHost(session, roomId);
    final target = await _requireTargetMember(session, roomId, targetUserId);

    await RoomMember.db.updateRow(session, target.copyWith(hasRaisedHand: false));

    await _roomService.broadcast(
      session,
      roomId,
      VoiceSpeakDeniedEvent(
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
      throw PermissionDeniedException(message: 'Only the host or co-host can do that.');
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
