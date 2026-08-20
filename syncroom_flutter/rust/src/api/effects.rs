//! Audio effects for the DJ booth — echo and filter sweeps. Filters reuse
//! the same RBJ biquad formulas as [`crate::api::eq`].

use std::f32::consts::PI;

struct BiquadCoeffs {
    b0: f32,
    b1: f32,
    b2: f32,
    a1: f32,
    a2: f32,
}

fn apply_biquad(samples: &[f32], coeffs: BiquadCoeffs) -> Vec<f32> {
    let (mut x1, mut x2, mut y1, mut y2) = (0.0, 0.0, 0.0, 0.0);
    samples
        .iter()
        .map(|&x0| {
            let y0 = coeffs.b0 * x0 + coeffs.b1 * x1 + coeffs.b2 * x2
                - coeffs.a1 * y1
                - coeffs.a2 * y2;
            x2 = x1;
            x1 = x0;
            y2 = y1;
            y1 = y0;
            y0
        })
        .collect()
}

fn lowpass_coeffs(sample_rate: f32, cutoff_hz: f32, q: f32) -> BiquadCoeffs {
    let w0 = 2.0 * PI * cutoff_hz / sample_rate;
    let (sin_w0, cos_w0) = w0.sin_cos();
    let alpha = sin_w0 / (2.0 * q);

    let b0 = (1.0 - cos_w0) / 2.0;
    let b1 = 1.0 - cos_w0;
    let b2 = (1.0 - cos_w0) / 2.0;
    let a0 = 1.0 + alpha;
    let a1 = -2.0 * cos_w0;
    let a2 = 1.0 - alpha;

    BiquadCoeffs { b0: b0 / a0, b1: b1 / a0, b2: b2 / a0, a1: a1 / a0, a2: a2 / a0 }
}

fn highpass_coeffs(sample_rate: f32, cutoff_hz: f32, q: f32) -> BiquadCoeffs {
    let w0 = 2.0 * PI * cutoff_hz / sample_rate;
    let (sin_w0, cos_w0) = w0.sin_cos();
    let alpha = sin_w0 / (2.0 * q);

    let b0 = (1.0 + cos_w0) / 2.0;
    let b1 = -(1.0 + cos_w0);
    let b2 = (1.0 + cos_w0) / 2.0;
    let a0 = 1.0 + alpha;
    let a1 = -2.0 * cos_w0;
    let a2 = 1.0 - alpha;

    BiquadCoeffs { b0: b0 / a0, b1: b1 / a0, b2: b2 / a0, a1: a1 / a0, a2: a2 / a0 }
}

/// Standard DJ filter-sweep low-pass. `q` around 0.7 is neutral; higher
/// values add resonance at the cutoff, the classic "filter knob" sound.
pub fn apply_lowpass(samples: Vec<f32>, sample_rate: u32, cutoff_hz: f32, q: f32) -> Vec<f32> {
    apply_biquad(&samples, lowpass_coeffs(sample_rate as f32, cutoff_hz, q))
}

/// Same as [`apply_lowpass`] but the other filter-sweep direction.
pub fn apply_highpass(samples: Vec<f32>, sample_rate: u32, cutoff_hz: f32, q: f32) -> Vec<f32> {
    apply_biquad(&samples, highpass_coeffs(sample_rate as f32, cutoff_hz, q))
}

/// Feedback delay — `mix` blends dry/wet (0.0 = dry only, 1.0 = wet only).
/// `feedback` should stay below 1.0 or the echo tail never decays.
pub fn apply_echo(
    samples: Vec<f32>,
    sample_rate: u32,
    delay_ms: f32,
    feedback: f32,
    mix: f32,
) -> Vec<f32> {
    let delay_samples = ((delay_ms / 1000.0) * sample_rate as f32).round() as usize;
    if delay_samples == 0 {
        return samples;
    }

    let feedback = feedback.clamp(0.0, 0.98);
    let mix = mix.clamp(0.0, 1.0);
    let mut buffer = vec![0.0f32; delay_samples];
    let mut write_pos = 0usize;

    samples
        .iter()
        .map(|&dry| {
            let delayed = buffer[write_pos];
            let wet = dry + delayed * feedback;
            buffer[write_pos] = wet;
            write_pos = (write_pos + 1) % delay_samples;
            dry * (1.0 - mix) + wet * mix
        })
        .collect()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn echo_with_zero_mix_is_unchanged() {
        let samples = vec![0.3, -0.2, 0.5, 0.1];
        let out = apply_echo(samples.clone(), 44100, 50.0, 0.4, 0.0);
        assert_eq!(samples, out);
    }

    #[test]
    fn lowpass_attenuates_high_frequency_tone() {
        let sample_rate = 44100.0;
        let high_tone: Vec<f32> = (0..4410)
            .map(|i| (2.0 * PI * 8000.0 * i as f32 / sample_rate).sin())
            .collect();
        let filtered = apply_lowpass(high_tone.clone(), 44100, 500.0, 0.7);

        let energy = |s: &[f32]| s.iter().map(|x| x * x).sum::<f32>();
        assert!(energy(&filtered) < energy(&high_tone) * 0.5);
    }
}
