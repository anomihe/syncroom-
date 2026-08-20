//! Beat-phase and tempo-sync math for the dual-deck engine — see
//! syncroom_master_prompt.md's desktop DJ booth section. This is the
//! Rust-side counterpart to the app's `ClockSyncEngine`: that one aligns
//! this device's clock with the server's; this one aligns one deck's beat
//! grid with another's.

/// A deck's current tempo and playback position, in samples — everything
/// [`beat_phase`] and [`sync_pitch_ratio`] need.
pub struct DeckClock {
    pub bpm: f64,
    pub position_samples: u64,
    pub sample_rate: u32,
}

/// Where in the current beat this deck is right now, as a fraction from
/// 0.0 (right on the beat) to just under 1.0 (about to hit the next beat).
pub fn beat_phase(clock: DeckClock) -> f64 {
    if clock.bpm <= 0.0 || clock.sample_rate == 0 {
        return 0.0;
    }
    let seconds = clock.position_samples as f64 / clock.sample_rate as f64;
    let beats_elapsed = seconds * clock.bpm / 60.0;
    beats_elapsed - beats_elapsed.floor()
}

/// The playback-rate multiplier `follower` should apply to match
/// `target`'s tempo — e.g. `1.04` means speed up by 4%. This handles tempo
/// only; DJs still nudge/jog for fine phase alignment, same as on real
/// hardware, so this deliberately doesn't try to correct [`beat_phase`]
/// directly.
pub fn sync_pitch_ratio(target: DeckClock, follower: DeckClock) -> f64 {
    if follower.bpm <= 0.0 {
        return 1.0;
    }
    target.bpm / follower.bpm
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn beat_phase_is_zero_at_the_start() {
        let clock = DeckClock { bpm: 120.0, position_samples: 0, sample_rate: 44100 };
        assert_eq!(beat_phase(clock), 0.0);
    }

    #[test]
    fn beat_phase_wraps_at_the_next_beat() {
        // 120 BPM = 0.5s/beat = 22050 samples/beat at 44.1kHz.
        let clock = DeckClock { bpm: 120.0, position_samples: 22050, sample_rate: 44100 };
        assert!(beat_phase(clock) < 1e-6);

        let mid_beat = DeckClock { bpm: 120.0, position_samples: 11025, sample_rate: 44100 };
        assert!((beat_phase(mid_beat) - 0.5).abs() < 1e-6);
    }

    #[test]
    fn sync_ratio_matches_target_tempo() {
        let target = DeckClock { bpm: 128.0, position_samples: 0, sample_rate: 44100 };
        let follower = DeckClock { bpm: 120.0, position_samples: 0, sample_rate: 44100 };
        let ratio = sync_pitch_ratio(target, follower);
        assert!((ratio - 128.0 / 120.0).abs() < 1e-9);
    }
}
