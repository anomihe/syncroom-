import 'package:youtube_explode_dart/youtube_explode_dart.dart';

import 'track_search_result.dart';

/// Searches YouTube directly from the client — the same approach
/// [YoutubeAudioResolver] (see playback/data/audio_resolver.dart) already
/// uses for stream resolution. youtube_explode_dart scrapes the public
/// search page rather than calling an authenticated API, so there's no key
/// to keep server-side and no server round trip needed.
class TrackSearchService {
  Future<List<TrackSearchResult>> searchYoutube(String query) async {
    final yt = YoutubeExplode();
    try {
      final results = await yt.search.search(query);
      return results
          .map(
            (video) => TrackSearchResult(
              videoId: video.id.value,
              title: video.title,
              author: video.author,
              thumbnailUrl: video.thumbnails.mediumResUrl,
              duration: video.duration,
            ),
          )
          .toList();
    } finally {
      yt.close();
    }
  }
}
