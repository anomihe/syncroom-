import 'package:syncroom_client/syncroom_client.dart';

import '../../../main.dart';

class PlaylistRepository {
  const PlaylistRepository();

  Future<Playlist> createPlaylist({
    required String name,
    String? description,
    bool isPublic = false,
  }) => client.playlist.createPlaylist(
    name: name,
    description: description,
    isPublic: isPublic,
  );

  Future<List<Playlist>> getMyPlaylists() => client.playlist.getMyPlaylists();

  Future<PlaylistDetail> getPlaylist(UuidValue playlistId) =>
      client.playlist.getPlaylist(playlistId);

  Future<void> deletePlaylist(UuidValue playlistId) =>
      client.playlist.deletePlaylist(playlistId);

  Future<PlaylistItem> addTrack(
    UuidValue playlistId, {
    required TrackSource source,
    required String sourceId,
    required String title,
    String? artist,
    String? albumArt,
    int durationMs = 0,
    String? streamUrl,
  }) => client.playlist.addTrack(
    playlistId,
    source: source,
    sourceId: sourceId,
    title: title,
    artist: artist,
    albumArt: albumArt,
    durationMs: durationMs,
    streamUrl: streamUrl,
  );

  Future<void> removeTrack(UuidValue playlistId, UuidValue itemId) =>
      client.playlist.removeTrack(playlistId, itemId);
}
