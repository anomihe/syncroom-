import 'package:syncroom_client/syncroom_client.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

/// Resolves a [Track] to a playable stream URL. One implementation per
/// [TrackSource] — swappable per Migration 2 (licensed music API) without
/// touching [PlaybackService] or any UI. See
/// syncroom_master_prompt.md Section 10.
abstract class AudioResolver {
  Future<String> resolveStreamUrl(Track track);
}

/// YouTube stream URLs expire (~6h) and are resolved fresh at play time —
/// never persisted to [Track.streamUrl].
class YoutubeAudioResolver implements AudioResolver {
  @override
  Future<String> resolveStreamUrl(Track track) async {
    final yt = YoutubeExplode();
    try {
      final manifest = await yt.videos.streamsClient.getManifest(
        track.sourceId,
      );
      final stream = manifest.audioOnly.withHighestBitrate();
      return stream.url.toString();
    } finally {
      yt.close();
    }
  }
}

/// Podcast episode `contentUrl` is a permanent public MP3/AAC URL, stored on
/// [Track.streamUrl] at add-time.
class PodcastAudioResolver implements AudioResolver {
  @override
  Future<String> resolveStreamUrl(Track track) async {
    final url = track.streamUrl;
    if (url == null)
      throw StateError('Podcast track ${track.id} has no stream URL.');
    return url;
  }
}

/// DigitalOcean Spaces permanent URL, stored on [Track.streamUrl] at
/// upload-time.
class UploadAudioResolver implements AudioResolver {
  @override
  Future<String> resolveStreamUrl(Track track) async {
    final url = track.streamUrl;
    if (url == null)
      throw StateError('Upload track ${track.id} has no stream URL.');
    return url;
  }
}

AudioResolver resolverFor(Track track) => switch (track.source) {
  TrackSource.youtube => YoutubeAudioResolver(),
  TrackSource.podcast => PodcastAudioResolver(),
  TrackSource.upload => UploadAudioResolver(),
  TrackSource.spotify => throw UnimplementedError(
    'Spotify integration is v2 — see Migration 2.',
  ),
};
