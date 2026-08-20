import 'package:serverpod/serverpod.dart';

import '../business/room_service.dart';
import '../generated/protocol.dart';

/// Broadcasts desktop DJ-booth actions to the room and logs them for the
/// analytics summary — see syncroom_master_prompt.md's desktop DJ booth
/// section. Host/co-host/DJ only, same gate as [PlaybackEndpoint].
class DjEndpoint extends Endpoint {
  static const _roomService = RoomService();

  @override
  bool get requireLogin => true;

  Future<void> broadcastCrossfade(
    Session session,
    UuidValue roomId,
    double position,
  ) async {
    final (_, _, profile) = await _requireDj(session, roomId);

    await _roomService.broadcast(
      session,
      roomId,
      DjCrossfaderEvent(
        roomId: roomId,
        fromUserId: profile.id,
        createdAt: DateTime.now(),
        position: position,
      ),
    );
    await _log(session, roomId, profile.id!, DjActionType.crossfade);
  }

  Future<void> broadcastSync(
    Session session,
    UuidValue roomId,
    double pitchRatio,
  ) async {
    final (_, _, profile) = await _requireDj(session, roomId);

    await _roomService.broadcast(
      session,
      roomId,
      DjSyncEvent(
        roomId: roomId,
        fromUserId: profile.id,
        createdAt: DateTime.now(),
        pitchRatio: pitchRatio,
      ),
    );
    await _log(session, roomId, profile.id!, DjActionType.tempoSync);
  }

  Future<void> logTrackLoad(Session session, UuidValue roomId) async {
    final (_, _, profile) = await _requireDj(session, roomId);
    await _log(session, roomId, profile.id!, DjActionType.trackLoad);
  }

  /// Action counts for the room's DJ booth sessions — the whole of "DJ
  /// analytics" at this scope: a real, queryable log, not a dashboard.
  Future<Map<String, int>> getAnalyticsSummary(
    Session session,
    UuidValue roomId,
  ) async {
    await _roomService.requireMembership(session, roomId);

    final events = await DjSessionEvent.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
    );

    final counts = <String, int>{};
    for (final event in events) {
      counts.update(event.actionType.name, (n) => n + 1, ifAbsent: () => 1);
    }
    return counts;
  }

  Future<(Room, RoomMember, AppUserProfile)> _requireDj(
    Session session,
    UuidValue roomId,
  ) async {
    final (room, member, profile) = await _roomService.requireMembership(
      session,
      roomId,
    );
    final isDj = member.role == MemberRole.host ||
        member.role == MemberRole.coHost ||
        member.role == MemberRole.dj;
    if (!isDj) {
      throw PermissionDeniedException(
        message: 'Only the DJ, host, or co-host can do that.',
      );
    }
    return (room, member, profile);
  }

  Future<void> _log(
    Session session,
    UuidValue roomId,
    UuidValue userId,
    DjActionType action,
  ) {
    return DjSessionEvent.db.insertRow(
      session,
      DjSessionEvent(roomId: roomId, userId: userId, actionType: action),
    );
  }
}
