/// A track loaded onto a DJ deck. Deliberately not the server's `Track`
/// model — deck loads are local/ephemeral (practice sessions, cueing up
/// the next track) and don't need a DB round trip or room association.
class DeckTrack {
  const DeckTrack({
    required this.title,
    this.artist,
    this.albumArt,
    required this.streamUrl,
    required this.durationMs,
  });

  final String title;
  final String? artist;
  final String? albumArt;
  final String streamUrl;
  final int durationMs;
}
