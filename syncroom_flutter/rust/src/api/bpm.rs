//! Energy-based tempo detection — simple, not state-of-the-art, but a real
//! working estimate: split into windows, flag windows whose energy spikes
//! well above the local running average (an onset), then take the median
//! interval between onsets as the beat period.

const WINDOW_SIZE: usize = 1024;
/// How many preceding windows the running-average baseline looks at.
const HISTORY_SIZE: usize = 43; // ~1s of history at 44.1kHz/1024-sample windows.
const ONSET_THRESHOLD: f32 = 1.3; // Energy must exceed the local average by 30%.
const MIN_BPM: f64 = 70.0;
const MAX_BPM: f64 = 180.0;

/// Estimate of `samples`' tempo in BPM, clamped/octave-corrected into
/// [`MIN_BPM`, `MAX_BPM`] — detectors like this commonly lock onto a
/// half/double-tempo harmonic, and folding back into a normal dance-music
/// range is the standard fix.
pub fn detect_bpm(samples: Vec<f32>, sample_rate: u32) -> f64 {
    let onset_indices = detect_onsets(&samples);
    if onset_indices.len() < 2 {
        return 0.0;
    }

    let mut intervals: Vec<usize> = onset_indices
        .windows(2)
        .map(|pair| pair[1] - pair[0])
        .collect();
    intervals.sort_unstable();

    let median_interval_windows = intervals[intervals.len() / 2];
    let seconds_per_beat =
        (median_interval_windows * WINDOW_SIZE) as f64 / sample_rate as f64;
    if seconds_per_beat <= 0.0 {
        return 0.0;
    }

    let mut bpm = 60.0 / seconds_per_beat;
    while bpm < MIN_BPM && bpm > 0.0 {
        bpm *= 2.0;
    }
    while bpm > MAX_BPM {
        bpm /= 2.0;
    }
    bpm
}

/// Indices (in window units) of windows flagged as beat onsets.
fn detect_onsets(samples: &[f32]) -> Vec<usize> {
    let energies: Vec<f32> = samples
        .chunks(WINDOW_SIZE)
        .map(|chunk| chunk.iter().map(|s| s * s).sum::<f32>() / chunk.len() as f32)
        .collect();

    let mut onsets = Vec::new();
    for i in 0..energies.len() {
        let history_start = i.saturating_sub(HISTORY_SIZE);
        if i == history_start {
            continue; // Not enough history yet.
        }
        let local_average: f32 =
            energies[history_start..i].iter().sum::<f32>() / (i - history_start) as f32;

        if local_average > 0.0 && energies[i] > local_average * ONSET_THRESHOLD {
            onsets.push(i);
        }
    }
    onsets
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::f32::consts::PI;

    /// Synthesizes a click track at `bpm` — short energy bursts spaced
    /// exactly one beat apart — the input shape this detector is designed
    /// for.
    fn click_track(bpm: f64, sample_rate: u32, beats: usize) -> Vec<f32> {
        let samples_per_beat = (60.0 / bpm * sample_rate as f64) as usize;
        let mut track = vec![0.0f32; samples_per_beat * beats];
        for beat in 0..beats {
            let start = beat * samples_per_beat;
            for i in 0..200.min(track.len() - start) {
                track[start + i] = (2.0 * PI * 1000.0 * i as f32 / sample_rate as f32).sin();
            }
        }
        track
    }

    #[test]
    fn detects_approximate_tempo_of_a_click_track() {
        let track = click_track(128.0, 44100, 16);
        let bpm = detect_bpm(track, 44100);
        assert!(bpm > 0.0, "expected a nonzero BPM estimate");
        // Onset-window quantization means this is approximate, not exact.
        assert!((bpm - 128.0).abs() < 15.0, "got {bpm}, expected near 128");
    }

    #[test]
    fn silence_yields_no_estimate() {
        let samples = vec![0.0; 44100 * 4];
        assert_eq!(detect_bpm(samples, 44100), 0.0);
    }
}
