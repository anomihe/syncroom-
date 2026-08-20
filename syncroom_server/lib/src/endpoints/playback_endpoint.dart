import 'package:serverpod/serverpod.dart';

import '../business/permission_checker.dart';
import '../business/room_service.dart';
import '../generated/protocol.dart';

class PlaybackEndpoint extends Endpoint {
  static const _roomService = RoomService();

  @override
  bool get requireLogin => true;

  Future<void> play(
    Session session,
    UuidValue roomId, {
    required UuidValue trackId,
    required double positionMs,
  }) async {
    final (room, _, _) = await _roomService.requirePermission(
      session,
      roomId,
      RoomAction.playbackControl,
    );

    final serverTimeMs = DateTime.now().millisecondsSinceEpoch.toDouble();

    await Room.db.updateRow(
      session,
      room.copyWith(lastPlayedTrackId: trackId, lastPlayedPositionMs: positionMs),
    );
    await _cachePlayback(session, roomId, trackId: trackId, positionMs: positionMs, isPlaying: true);

    await _roomService.broadcast(
      session,
      roomId,
      PlaybackPlayEvent(
        roomId: roomId,
        createdAt: DateTime.now(),
        trackId: trackId,
        positionMs: positionMs,
        serverTimeMs: serverTimeMs,
      ),
    );
  }

  Future<void> pause(
    Session session,
    UuidValue roomId, {
    required double positionMs,
  }) async {
    final (room, _, _) = await _roomService.requirePermission(
      session,
      roomId,
      RoomAction.playbackControl,
    );

    await Room.db.updateRow(session, room.copyWith(lastPlayedPositionMs: positionMs));
    await _cachePlayback(
      session,
      roomId,
      trackId: room.lastPlayedTrackId,
      positionMs: positionMs,
      isPlaying: false,
    );

    await _roomService.broadcast(
      session,
      roomId,
      PlaybackPauseEvent(roomId: roomId, createdAt: DateTime.now(), positionMs: positionMs),
    );
  }

  Future<void> seek(
    Session session,
    UuidValue roomId, {
    required double positionMs,
  }) async {
    final (room, _, _) = await _roomService.requirePermission(
      session,
      roomId,
      RoomAction.playbackControl,
    );

    await Room.db.updateRow(session, room.copyWith(lastPlayedPositionMs: positionMs));
    await _cachePlayback(
      session,
      roomId,
      trackId: room.lastPlayedTrackId,
      positionMs: positionMs,
      isPlaying: true,
    );

    await _roomService.broadcast(
      session,
      roomId,
      PlaybackSeekEvent(roomId: roomId, createdAt: DateTime.now(), positionMs: positionMs),
    );
  }

  /// Advances to the next unplayed queue item, ordered by [QueueItem.position].
  /// Broadcasts [PlaybackEndedEvent] if the queue is empty.
  Future<void> next(Session session, UuidValue roomId) async {
    final (room, _, _) = await _roomService.requirePermission(
      session,
      roomId,
      RoomAction.playbackSkip,
    );

    final nextItem = await QueueItem.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(roomId) & t.played.equals(false),
      orderBy: (t) => t.position,
    );

    if (nextItem == null) {
      await _roomService.broadcast(
        session,
        roomId,
        PlaybackEndedEvent(roomId: roomId, createdAt: DateTime.now()),
      );
      return;
    }

    final track = await Track.db.findById(session, nextItem.trackId);
    if (track == null) {
      throw RoomNotFoundException(message: 'Queued track no longer exists.');
    }

    await QueueItem.db.updateRow(session, nextItem.copyWith(played: true));
    await Room.db.updateRow(
      session,
      room.copyWith(lastPlayedTrackId: track.id, lastPlayedPositionMs: 0),
    );
    await _cachePlayback(session, roomId, trackId: track.id, positionMs: 0, isPlaying: true);

    await _roomService.broadcast(
      session,
      roomId,
      PlaybackNextEvent(roomId: roomId, createdAt: DateTime.now(), track: track),
    );
  }

  /// Host-only silent heartbeat, refreshed every 5s while playing. Keeps
  /// Redis primed so a rejoining client's snapshot has an accurate position
  /// without waiting for the next playback event. Does not broadcast.
  Future<void> sendHeartbeat(
    Session session,
    UuidValue roomId, {
    required UuidValue trackId,
    required double positionMs,
  }) async {
    final (_, member, _) = await _roomService.requireMembership(session, roomId);
    if (member.role != MemberRole.host && member.role != MemberRole.coHost) {
      throw PermissionDeniedException(message: 'Only the host can send a heartbeat.');
    }

    await _cachePlayback(session, roomId, trackId: trackId, positionMs: positionMs, isPlaying: true);
  }

  Future<void> _cachePlayback(
    Session session,
    UuidValue roomId, {
    required UuidValue? trackId,
    required double positionMs,
    required bool isPlaying,
  }) async {
    await session.caches.global.put(
      _roomService.playbackCacheKey(roomId),
      PlaybackState(
        trackId: trackId,
        positionMs: positionMs,
        isPlaying: isPlaying,
        updatedAt: DateTime.now(),
      ),
      lifetime: const Duration(minutes: 10),
    );
  }
}
