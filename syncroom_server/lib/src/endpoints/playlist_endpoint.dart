import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

/// Playlist CRUD + track management. No tier limits yet — see
/// [SubscriptionTier]'s doc comment: everything is unlocked until
/// `FeatureFlagsService.PAYMENTS_ENABLED` exists.
class PlaylistEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<AppUserProfile> _requireProfile(Session session) async {
    final authUserId = session.authenticated!.authUserId;
    final profile = await AppUserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (profile == null) {
      throw ProfileNotFoundException(message: 'Complete onboarding first.');
    }
    return profile;
  }

  Future<Playlist> _requireOwnedPlaylist(
    Session session,
    UuidValue playlistId,
    UuidValue ownerId,
  ) async {
    final playlist = await Playlist.db.findById(session, playlistId);
    if (playlist == null) {
      throw Exception('Playlist not found.');
    }
    if (playlist.userId != ownerId) {
      throw PermissionDeniedException(message: 'Not your playlist.');
    }
    return playlist;
  }

  Future<Playlist> createPlaylist(
    Session session, {
    required String name,
    String? description,
    bool isPublic = false,
  }) async {
    final me = await _requireProfile(session);
    return Playlist.db.insertRow(
      session,
      Playlist(
        userId: me.id!,
        name: name.trim(),
        description: description?.trim(),
        isPublic: isPublic,
      ),
    );
  }

  Future<List<Playlist>> getMyPlaylists(Session session) async {
    final me = await _requireProfile(session);
    return Playlist.db.find(
      session,
      where: (t) => t.userId.equals(me.id!),
      orderBy: (t) => t.updatedAt,
      orderDescending: true,
    );
  }

  Future<PlaylistDetail> getPlaylist(Session session, UuidValue playlistId) async {
    final me = await _requireProfile(session);
    final playlist = await Playlist.db.findById(session, playlistId);
    if (playlist == null) {
      throw Exception('Playlist not found.');
    }
    if (!playlist.isPublic && playlist.userId != me.id) {
      throw PermissionDeniedException(message: 'This playlist is private.');
    }

    final items = await PlaylistItem.db.find(
      session,
      where: (t) => t.playlistId.equals(playlistId),
      orderBy: (t) => t.position,
    );
    final tracks = items.isEmpty
        ? <Track>[]
        : await Track.db.find(
            session,
            where: (t) => t.id.inSet(items.map((i) => i.trackId).toSet()),
          );

    return PlaylistDetail(playlist: playlist, items: items, tracks: tracks);
  }

  Future<Playlist> updatePlaylist(
    Session session,
    UuidValue playlistId, {
    String? name,
    String? description,
    String? coverImageUrl,
    bool? isPublic,
  }) async {
    final me = await _requireProfile(session);
    final playlist = await _requireOwnedPlaylist(session, playlistId, me.id!);

    return Playlist.db.updateRow(
      session,
      playlist.copyWith(
        name: name?.trim() ?? playlist.name,
        description: description?.trim() ?? playlist.description,
        coverImageUrl: coverImageUrl ?? playlist.coverImageUrl,
        isPublic: isPublic ?? playlist.isPublic,
        updatedAt: DateTime.now(),
      ),
    );
  }

  Future<void> deletePlaylist(Session session, UuidValue playlistId) async {
    final me = await _requireProfile(session);
    final playlist = await _requireOwnedPlaylist(session, playlistId, me.id!);

    await PlaylistItem.db.deleteWhere(
      session,
      where: (t) => t.playlistId.equals(playlistId),
    );
    await Playlist.db.deleteRow(session, playlist);
  }

  /// Finds an existing [Track] by source+sourceId or creates one, then
  /// appends it — mirrors [QueueEndpoint.add]'s track resolution.
  Future<PlaylistItem> addTrack(
    Session session,
    UuidValue playlistId, {
    required TrackSource source,
    required String sourceId,
    required String title,
    String? artist,
    String? albumArt,
    int durationMs = 0,
    String? streamUrl,
  }) async {
    final me = await _requireProfile(session);
    final playlist = await _requireOwnedPlaylist(session, playlistId, me.id!);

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
        addedByUserId: me.id!,
      ),
    );

    final currentCount = await PlaylistItem.db.count(
      session,
      where: (t) => t.playlistId.equals(playlistId),
    );

    final item = await PlaylistItem.db.insertRow(
      session,
      PlaylistItem(playlistId: playlistId, trackId: track.id!, position: currentCount),
    );

    await Playlist.db.updateRow(session, playlist.copyWith(updatedAt: DateTime.now()));

    return item;
  }

  Future<void> removeTrack(
    Session session,
    UuidValue playlistId,
    UuidValue itemId,
  ) async {
    final me = await _requireProfile(session);
    await _requireOwnedPlaylist(session, playlistId, me.id!);

    final item = await PlaylistItem.db.findById(session, itemId);
    if (item == null || item.playlistId != playlistId) return;
    await PlaylistItem.db.deleteRow(session, item);
  }

  Future<void> reorderTrack(
    Session session,
    UuidValue playlistId,
    UuidValue itemId,
    int newPosition,
  ) async {
    final me = await _requireProfile(session);
    await _requireOwnedPlaylist(session, playlistId, me.id!);

    final item = await PlaylistItem.db.findById(session, itemId);
    if (item == null || item.playlistId != playlistId) return;
    await PlaylistItem.db.updateRow(session, item.copyWith(position: newPosition));
  }
}
