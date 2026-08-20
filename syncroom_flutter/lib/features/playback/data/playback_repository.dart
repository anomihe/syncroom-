import 'package:syncroom_client/syncroom_client.dart';

import '../../../main.dart';

class PlaybackRepository {
  const PlaybackRepository();

  Future<void> play(
    UuidValue roomId, {
    required UuidValue trackId,
    required double positionMs,
  }) {
    return client.playback.play(
      roomId,
      trackId: trackId,
      positionMs: positionMs,
    );
  }

  Future<void> pause(UuidValue roomId, {required double positionMs}) {
    return client.playback.pause(roomId, positionMs: positionMs);
  }

  Future<void> seek(UuidValue roomId, {required double positionMs}) {
    return client.playback.seek(roomId, positionMs: positionMs);
  }

  Future<void> next(UuidValue roomId) => client.playback.next(roomId);

  Future<void> sendHeartbeat(
    UuidValue roomId, {
    required UuidValue trackId,
    required double positionMs,
  }) {
    return client.playback.sendHeartbeat(
      roomId,
      trackId: trackId,
      positionMs: positionMs,
    );
  }
}
