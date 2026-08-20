import 'package:serverpod/serverpod.dart';

import '../business/permission_checker.dart';
import '../business/room_service.dart';
import '../generated/protocol.dart';

class QueueEndpoint extends Endpoint {
  static const _roomService = RoomService();

  @override
  bool get requireLogin => true;

  /// Finds an existing [Track] by source+sourceId or creates one, then adds
  /// it to the end of the room's queue. The full track descriptor is passed
  /// in because the client typically just resolved it from a search result
  /// (YouTube/podcast) that isn't in our DB yet — see Section 10.
  Future<QueueItem> add(
    Session session,
    UuidValue roomId, {
    required TrackSource source,
    required String sourceId,
    required String title,
    String? artist,
    String? albumArt,
    int durationMs = 0,
    String? streamUrl,
  }) async {
    final (_, _, profile) = await _roomService.requirePermission(
      session,
      roomId,
      RoomAction.queueAdd,
    );

    var track = await Track.db.findFirstRow(
      session,
      where: (t) => t.source.equals(source) & t.sourceId.equals(sourceId),
    );
    track ??= await Track.db.insertRow(
      session,
      Track(
        source: source,
        sourceId: sourceId,
        title: title,
        artist: artist,
        albumArt: albumArt,
        durationMs: durationMs,
        streamUrl: streamUrl,
        addedByUserId: profile.id!,
      ),
    );

    final currentCount = await QueueItem.db.count(
      session,
      where: (t) => t.roomId.equals(roomId) & t.played.equals(false),
    );

    final queueItem = await QueueItem.db.insertRow(
      session,
      QueueItem(
        roomId: roomId,
        trackId: track.id!,
        position: currentCount,
        addedByUserId: profile.id!,
      ),
    );

    await _roomService.broadcast(
      session,
      roomId,
      QueueAddEvent(
        roomId: roomId,
        fromUserId: profile.id,
        createdAt: DateTime.now(),
        queueItemId: queueItem.id!,
        track: track,
        position: queueItem.position,
      ),
    );

    return queueItem;
  }

  /// Host/co-host/DJ can remove anything; anyone can remove a track they
  /// added themselves.
  Future<void> remove(Session session, UuidValue roomId, UuidValue queueItemId) async {
    final (_, member, profile) = await _roomService.requireMembership(session, roomId);

    final queueItem = await QueueItem.db.findById(session, queueItemId);
    if (queueItem == null || queueItem.roomId != roomId) {
      throw RoomNotFoundException(message: 'Queue item not found.');
    }

    final isPrivileged =
        member.role == MemberRole.host ||
        member.role == MemberRole.coHost ||
        member.role == MemberRole.dj;
    if (!isPrivileged && queueItem.addedByUserId != profile.id) {
      throw PermissionDeniedException(
        message: 'You can only remove tracks you added.',
      );
    }

    await QueueItem.db.deleteRow(session, queueItem);

    await _roomService.broadcast(
      session,
      roomId,
      QueueRemoveEvent(
        roomId: roomId,
        fromUserId: profile.id,
        createdAt: DateTime.now(),
        queueItemId: queueItemId,
      ),
    );
  }

  /// Host/co-host/DJ only — reordering the whole queue is a host-level
  /// control, not covered by the per-guest permission flags in Section 19.
  Future<void> reorder(
    Session session,
    UuidValue roomId,
    UuidValue queueItemId,
    int newPosition,
  ) async {
    final (_, member, profile) = await _roomService.requireMembership(session, roomId);
    final isPrivileged =
        member.role == MemberRole.host ||
        member.role == MemberRole.coHost ||
        member.role == MemberRole.dj;
    if (!isPrivileged) {
      throw PermissionDeniedException(
        message: 'Only the host can reorder the queue.',
      );
    }

    final queueItem = await QueueItem.db.findById(session, queueItemId);
    if (queueItem == null || queueItem.roomId != roomId) {
      throw RoomNotFoundException(message: 'Queue item not found.');
    }

    await QueueItem.db.updateRow(session, queueItem.copyWith(position: newPosition));

    await _roomService.broadcast(
      session,
      roomId,
      QueueReorderEvent(
        roomId: roomId,
        fromUserId: profile.id,
        createdAt: DateTime.now(),
        queueItemId: queueItemId,
        newPosition: newPosition,
      ),
    );
  }
}
