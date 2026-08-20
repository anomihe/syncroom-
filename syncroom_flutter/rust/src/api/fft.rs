//! Spectral analysis — backs the DJ booth's spectrum visualizer and is the
//! building block [`crate::api::bpm`] uses for onset detection. See
//! syncroom_master_prompt.md's desktop DJ booth section.

use rustfft::{num_complex::Complex, FftPlanner};

/// Magnitude spectrum of `samples` (mono PCM, any sample rate), normalized
/// by length. Only the first half is returned — the second half of a real
/// signal's FFT is the mirror image and carries no extra information.
pub fn magnitude_spectrum(samples: Vec<f32>) -> Vec<f32> {
    let len = samples.len();
    if len == 0 {
        return Vec::new();
    }

    let mut buffer: Vec<Complex<f32>> = samples
        .iter()
        .map(|&sample| Complex { re: sample, im: 0.0 })
        .collect();

    let mut planner = FftPlanner::new();
    let fft = planner.plan_fft_forward(len);
    fft.process(&mut buffer);

    buffer
        .iter()
        .take(len / 2)
        .map(|c| c.norm() / len as f32)
        .collect()
}

/// Splits `samples` into `bucket_count` evenly-sized magnitude buckets by
/// averaging — what a level-meter/visualizer widget actually wants to draw,
/// rather than the raw (much longer) spectrum.
pub fn spectrum_buckets(samples: Vec<f32>, bucket_count: usize) -> Vec<f32> {
    let spectrum = magnitude_spectrum(samples);
    if spectrum.is_empty() || bucket_count == 0 {
        return vec![0.0; bucket_count];
    }

    let bucket_size = (spectrum.len() as f64 / bucket_count as f64).ceil() as usize;
    let bucket_size = bucket_size.max(1);

    (0..bucket_count)
        .map(|i| {
            let start = i * bucket_size;
            if start >= spectrum.len() {
                return 0.0;
            }
            let end = (start + bucket_size).min(spectrum.len());
            let slice = &spectrum[start..end];
            slice.iter().sum::<f32>() / slice.len() as f32
        })
        .collect()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn silence_has_zero_magnitude() {
        let samples = vec![0.0; 1024];
        let spectrum = magnitude_spectrum(samples);
        assert!(spectrum.iter().all(|&m| m.abs() < 1e-6));
    }

    #[test]
    fn spectrum_is_half_input_length() {
        let samples = vec![0.5; 512];
        assert_eq!(magnitude_spectrum(samples).len(), 256);
    }

    #[test]
    fn buckets_match_requested_count() {
        let samples: Vec<f32> = (0..2048).map(|i| (i as f32).sin()).collect();
        assert_eq!(spectrum_buckets(samples, 16).len(), 16);
    }
}
