import 'package:syncroom_client/syncroom_client.dart';

import '../../../main.dart';

class QueueRepository {
  const QueueRepository();

  Future<QueueItem> add(
    UuidValue roomId, {
    required TrackSource source,
    required String sourceId,
    required String title,
    String? artist,
    String? albumArt,
    int durationMs = 0,
    String? streamUrl,
  }) {
    return client.queue.add(
      roomId,
      source: source,
      sourceId: sourceId,
      title: title,
      artist: artist,
      albumArt: albumArt,
      durationMs: durationMs,
      streamUrl: streamUrl,
    );
  }

  Future<void> remove(UuidValue roomId, UuidValue queueItemId) {
    return client.queue.remove(roomId, queueItemId);
  }

  Future<void> reorder(
    UuidValue roomId,
    UuidValue queueItemId,
    int newPosition,
  ) {
    return client.queue.reorder(roomId, queueItemId, newPosition);
  }
}
