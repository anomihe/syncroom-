//! 3-band parametric EQ using biquad filters — see
//! syncroom_master_prompt.md ("Apply 3-band parametric EQ using biquad
//! filters"). Coefficients follow Robert Bristow-Johnson's Audio EQ
//! Cookbook, the standard reference for these formulas.

use std::f32::consts::PI;

/// Gain in dB for each band. 0.0 is unity (no change); negative cuts,
/// positive boosts.
pub struct EqBands {
    pub low_gain_db: f32,
    pub mid_gain_db: f32,
    pub high_gain_db: f32,
}

struct BiquadCoeffs {
    b0: f32,
    b1: f32,
    b2: f32,
    a1: f32,
    a2: f32,
}

struct BiquadState {
    coeffs: BiquadCoeffs,
    x1: f32,
    x2: f32,
    y1: f32,
    y2: f32,
}

impl BiquadState {
    fn new(coeffs: BiquadCoeffs) -> Self {
        Self { coeffs, x1: 0.0, x2: 0.0, y1: 0.0, y2: 0.0 }
    }

    fn process(&mut self, x0: f32) -> f32 {
        let c = &self.coeffs;
        let y0 = c.b0 * x0 + c.b1 * self.x1 + c.b2 * self.x2 - c.a1 * self.y1 - c.a2 * self.y2;
        self.x2 = self.x1;
        self.x1 = x0;
        self.y2 = self.y1;
        self.y1 = y0;
        y0
    }
}

fn low_shelf(sample_rate: f32, freq_hz: f32, gain_db: f32) -> BiquadCoeffs {
    let a = 10f32.powf(gain_db / 40.0);
    let w0 = 2.0 * PI * freq_hz / sample_rate;
    let (sin_w0, cos_w0) = w0.sin_cos();
    let shelf_slope = 1.0; // S=1 — a gentle, musical shelf slope.
    let alpha = sin_w0 / 2.0 * ((a + 1.0 / a) * (1.0 / shelf_slope - 1.0) + 2.0).sqrt();
    let sqrt_a = a.sqrt();

    let b0 = a * ((a + 1.0) - (a - 1.0) * cos_w0 + 2.0 * sqrt_a * alpha);
    let b1 = 2.0 * a * ((a - 1.0) - (a + 1.0) * cos_w0);
    let b2 = a * ((a + 1.0) - (a - 1.0) * cos_w0 - 2.0 * sqrt_a * alpha);
    let a0 = (a + 1.0) + (a - 1.0) * cos_w0 + 2.0 * sqrt_a * alpha;
    let a1 = -2.0 * ((a - 1.0) + (a + 1.0) * cos_w0);
    let a2 = (a + 1.0) + (a - 1.0) * cos_w0 - 2.0 * sqrt_a * alpha;

    BiquadCoeffs { b0: b0 / a0, b1: b1 / a0, b2: b2 / a0, a1: a1 / a0, a2: a2 / a0 }
}

fn high_shelf(sample_rate: f32, freq_hz: f32, gain_db: f32) -> BiquadCoeffs {
    let a = 10f32.powf(gain_db / 40.0);
    let w0 = 2.0 * PI * freq_hz / sample_rate;
    let (sin_w0, cos_w0) = w0.sin_cos();
    let shelf_slope = 1.0;
    let alpha = sin_w0 / 2.0 * ((a + 1.0 / a) * (1.0 / shelf_slope - 1.0) + 2.0).sqrt();
    let sqrt_a = a.sqrt();

    let b0 = a * ((a + 1.0) + (a - 1.0) * cos_w0 + 2.0 * sqrt_a * alpha);
    let b1 = -2.0 * a * ((a - 1.0) + (a + 1.0) * cos_w0);
    let b2 = a * ((a + 1.0) + (a - 1.0) * cos_w0 - 2.0 * sqrt_a * alpha);
    let a0 = (a + 1.0) - (a - 1.0) * cos_w0 + 2.0 * sqrt_a * alpha;
    let a1 = 2.0 * ((a - 1.0) - (a + 1.0) * cos_w0);
    let a2 = (a + 1.0) - (a - 1.0) * cos_w0 - 2.0 * sqrt_a * alpha;

    BiquadCoeffs { b0: b0 / a0, b1: b1 / a0, b2: b2 / a0, a1: a1 / a0, a2: a2 / a0 }
}

fn peaking(sample_rate: f32, freq_hz: f32, gain_db: f32, q: f32) -> BiquadCoeffs {
    let a = 10f32.powf(gain_db / 40.0);
    let w0 = 2.0 * PI * freq_hz / sample_rate;
    let (sin_w0, cos_w0) = w0.sin_cos();
    let alpha = sin_w0 / (2.0 * q);

    let b0 = 1.0 + alpha * a;
    let b1 = -2.0 * cos_w0;
    let b2 = 1.0 - alpha * a;
    let a0 = 1.0 + alpha / a;
    let a1 = -2.0 * cos_w0;
    let a2 = 1.0 - alpha / a;

    BiquadCoeffs { b0: b0 / a0, b1: b1 / a0, b2: b2 / a0, a1: a1 / a0, a2: a2 / a0 }
}

fn apply(samples: &[f32], coeffs: BiquadCoeffs) -> Vec<f32> {
    let mut state = BiquadState::new(coeffs);
    samples.iter().map(|&x| state.process(x)).collect()
}

/// Runs `samples` through low-shelf (250Hz) → mid-peak (1kHz) →
/// high-shelf (4kHz) biquads in series, in that order.
pub fn apply_three_band_eq(samples: Vec<f32>, sample_rate: u32, bands: EqBands) -> Vec<f32> {
    let sr = sample_rate as f32;
    let low = apply(&samples, low_shelf(sr, 250.0, bands.low_gain_db));
    let mid = apply(&low, peaking(sr, 1000.0, bands.mid_gain_db, 0.7));
    apply(&mid, high_shelf(sr, 4000.0, bands.high_gain_db))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn unity_gain_is_near_identity() {
        let samples: Vec<f32> = (0..1000).map(|i| (i as f32 * 0.1).sin()).collect();
        let bands = EqBands { low_gain_db: 0.0, mid_gain_db: 0.0, high_gain_db: 0.0 };
        let out = apply_three_band_eq(samples.clone(), 44100, bands);
        for (a, b) in samples.iter().zip(out.iter()) {
            assert!((a - b).abs() < 0.05, "expected near-identity at unity gain");
        }
    }

    #[test]
    fn boosting_low_band_increases_bass_energy() {
        // 80Hz tone — squarely in the low shelf's passband.
        let sample_rate = 44100.0;
        let samples: Vec<f32> = (0..4410)
            .map(|i| (2.0 * PI * 80.0 * i as f32 / sample_rate).sin())
            .collect();

        let flat = apply_three_band_eq(
            samples.clone(),
            44100,
            EqBands { low_gain_db: 0.0, mid_gain_db: 0.0, high_gain_db: 0.0 },
        );
        let boosted = apply_three_band_eq(
            samples,
            44100,
            EqBands { low_gain_db: 12.0, mid_gain_db: 0.0, high_gain_db: 0.0 },
        );

        let energy = |s: &[f32]| s.iter().map(|x| x * x).sum::<f32>();
        assert!(energy(&boosted) > energy(&flat));
    }
}
