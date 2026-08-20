import 'package:serverpod/serverpod.dart';

import '../business/room_service.dart';
import '../generated/protocol.dart';

/// Powers the "Continue listening" resume card — see
/// syncroom_master_prompt.md Section 21.
class RoomSessionEndpoint extends Endpoint {
  static const _roomService = RoomService();

  @override
  bool get requireLogin => true;

  static const _resumeWindow = Duration(days: 7);

  /// Sent every 10s while a client is in a room, playing or not — see
  /// Section 21's heartbeat note. Cheap upsert; not gated on room
  /// membership since a stale/left client's last heartbeat is still useful
  /// resume data.
  Future<void> heartbeat(
    Session session,
    UuidValue roomId, {
    UuidValue? trackId,
    double? positionMs,
  }) async {
    final profile = await _roomService.requireProfile(session);

    final existing = await RoomSession.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(roomId) & t.userId.equals(profile.id!),
    );

    if (existing != null) {
      await RoomSession.db.updateRow(
        session,
        existing.copyWith(
          lastTrackId: trackId,
          lastPositionMs: positionMs,
          lastActiveAt: DateTime.now(),
        ),
      );
    } else {
      await RoomSession.db.insertRow(
        session,
        RoomSession(
          roomId: roomId,
          userId: profile.id!,
          lastTrackId: trackId,
          lastPositionMs: positionMs,
        ),
      );
    }
  }

  /// Null if there's no session, or the most recent one is older than 7
  /// days — see Section 21 ("Show 'Continue listening' card if lastActiveAt
  /// within 7 days").
  Future<LastSessionDetail?> getLastSession(Session session) async {
    final profile = await _roomService.requireProfile(session);

    final sessions = await RoomSession.db.find(
      session,
      where: (t) => t.userId.equals(profile.id!),
      orderBy: (t) => t.lastActiveAt,
      orderDescending: true,
      limit: 1,
    );
    if (sessions.isEmpty) return null;

    final last = sessions.first;
    if (DateTime.now().difference(last.lastActiveAt) > _resumeWindow) {
      return null;
    }

    final room = await Room.db.findById(session, last.roomId);
    if (room == null) return null;

    final trackId = last.lastTrackId;
    final track = trackId == null ? null : await Track.db.findById(session, trackId);

    final activeListenerCount = await RoomMember.db.count(
      session,
      where: (t) =>
          t.roomId.equals(last.roomId) &
          t.presenceStatus.equals(MemberPresenceStatus.active),
    );

    return LastSessionDetail(
      session: last,
      room: room,
      track: track,
      activeListenerCount: activeListenerCount,
    );
  }
}
