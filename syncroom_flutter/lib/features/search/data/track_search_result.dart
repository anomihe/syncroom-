/// One YouTube result from [TrackSearchService.searchYoutube] — enough to
/// render a result tile and, if the user adds it, to populate a
/// `PlaylistRepository.addTrack`/`QueueRepository.add` call directly.
class TrackSearchResult {
  const TrackSearchResult({
    required this.videoId,
    required this.title,
    required this.author,
    required this.thumbnailUrl,
    this.duration,
  });

  final String videoId;
  final String title;
  final String author;
  final String thumbnailUrl;
  final Duration? duration;
}
