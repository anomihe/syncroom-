import 'package:syncroom_client/syncroom_client.dart';

import '../../../main.dart';

class DjRepository {
  const DjRepository();

  Future<void> broadcastCrossfade(UuidValue roomId, double position) =>
      client.dj.broadcastCrossfade(roomId, position);

  Future<void> broadcastSync(UuidValue roomId, double pitchRatio) =>
      client.dj.broadcastSync(roomId, pitchRatio);

  Future<void> logTrackLoad(UuidValue roomId) => client.dj.logTrackLoad(roomId);

  Future<Map<String, int>> getAnalyticsSummary(UuidValue roomId) =>
      client.dj.getAnalyticsSummary(roomId);
}
