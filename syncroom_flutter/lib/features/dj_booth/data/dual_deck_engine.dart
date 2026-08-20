import 'dart:math' as math;

import '../../../src/rust/api/clock.dart';
import 'dj_deck.dart';

/// A fixed stand-in sample rate used only to convert deck playback
/// position (a `Duration`) into the "samples" unit syncroom_dsp's clock
/// math expects. It cancels out exactly — [DeckClock.positionSamples]
/// divided by this same rate always yields the true elapsed seconds,
/// regardless of the track's real sample rate — so no actual PCM access is
/// needed for beat-phase/tempo-sync math.
const _nominalSampleRate = 44100;

/// Two decks, a crossfader, and tempo sync — the desktop DJ booth's mixer.
/// See syncroom_master_prompt.md's desktop DJ booth section.
class DualDeckEngine {
  final DjDeck deckA = DjDeck();
  final DjDeck deckB = DjDeck();

  double _crossfader = 0.5; // 0.0 = full A, 1.0 = full B.
  double get crossfader => _crossfader;

  /// Constant-power crossfade — linear fader position, but the gain curve
  /// follows a quarter sine/cosine so the perceived loudness doesn't dip in
  /// the middle the way a naive linear blend would.
  Future<void> setCrossfader(double value) async {
    _crossfader = value.clamp(0.0, 1.0);
    await _applyGains();
  }

  Future<void> setDeckVolume(DjDeck deck, double volume) async {
    deck.baseVolume = volume.clamp(0.0, 1.0);
    await _applyGains();
  }

  Future<void> _applyGains() async {
    final gainA = math.cos(_crossfader * math.pi / 2);
    final gainB = math.sin(_crossfader * math.pi / 2);
    await deckA.player.setVolume(gainA * deckA.baseVolume);
    await deckB.player.setVolume(gainB * deckB.baseVolume);
  }

  /// Adjusts [follower]'s playback speed to match [target]'s tempo (using
  /// each deck's manually entered BPM) and returns the ratio that was
  /// applied. DJs still nudge/jog for fine phase alignment — same as real
  /// hardware, see syncroom_dsp's clock module doc comment.
  Future<double> sync({required DjDeck target, required DjDeck follower}) async {
    final ratio = await syncPitchRatio(
      target: DeckClock(
        bpm: target.bpm,
        positionSamples: BigInt.zero,
        sampleRate: _nominalSampleRate,
      ),
      follower: DeckClock(
        bpm: follower.bpm,
        positionSamples: BigInt.zero,
        sampleRate: _nominalSampleRate,
      ),
    );
    await follower.player.setSpeed(ratio);
    return ratio;
  }

  /// Where [deck] is in its current beat (0.0 = on the beat), from its
  /// manually entered BPM and live playback position — drives the
  /// beat-phase pulse indicator.
  Future<double> beatPhaseFor(DjDeck deck) {
    final positionSamples = BigInt.from(
      (deck.player.position.inMilliseconds / 1000 * _nominalSampleRate).round(),
    );
    return beatPhase(
      clock: DeckClock(
        bpm: deck.bpm,
        positionSamples: positionSamples,
        sampleRate: _nominalSampleRate,
      ),
    );
  }

  Future<void> dispose() async {
    await deckA.dispose();
    await deckB.dispose();
  }
}
