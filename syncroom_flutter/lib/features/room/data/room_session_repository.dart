import 'package:syncroom_client/syncroom_client.dart';

import '../../../main.dart';

class RoomSessionRepository {
  const RoomSessionRepository();

  Future<void> heartbeat(
    UuidValue roomId, {
    UuidValue? trackId,
    double? positionMs,
  }) => client.roomSession.heartbeat(
    roomId,
    trackId: trackId,
    positionMs: positionMs,
  );

  Future<LastSessionDetail?> getLastSession() =>
      client.roomSession.getLastSession();
}
