import 'package:just_audio/just_audio.dart';

import 'deck_track.dart';

/// One deck — a `just_audio` player plus the DJ-facing state (manually
/// entered BPM; auto-detection would need a PCM decode pipeline this app
/// doesn't have, so syncroom_dsp's BPM detector stays a tested,
/// ready-to-wire library rather than fed fake data here).
class DjDeck {
  final AudioPlayer player = AudioPlayer();
  DeckTrack? track;
  double bpm = 120.0;
  double baseVolume = 1.0;

  Future<void> load(DeckTrack newTrack) async {
    track = newTrack;
    await player.setAudioSource(AudioSource.uri(Uri.parse(newTrack.streamUrl)));
  }

  Future<void> play() => player.play();

  Future<void> pause() => player.pause();

  Future<void> seek(Duration position) => player.seek(position);

  Future<void> dispose() => player.dispose();
}
