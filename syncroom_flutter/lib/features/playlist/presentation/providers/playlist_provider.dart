import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:syncroom_client/syncroom_client.dart';

import '../../data/playlist_repository.dart';

final playlistRepositoryProvider = Provider<PlaylistRepository>(
  (ref) => const PlaylistRepository(),
);

final myPlaylistsProvider = FutureProvider<List<Playlist>>((ref) {
  return ref.read(playlistRepositoryProvider).getMyPlaylists();
});

final playlistDetailProvider = FutureProvider.family<PlaylistDetail, UuidValue>(
  (ref, playlistId) {
    return ref.read(playlistRepositoryProvider).getPlaylist(playlistId);
  },
);
