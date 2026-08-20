import '../generated/protocol.dart';

/// Preset paid-room entry prices in kobo (NGN) — see syncroom_master_prompt.md
/// Section 20's price tier table. Platform takes 20%, host earns 80%; that
/// split happens at payout time (provisioned separately), not here.
extension PriceTierAmount on PriceTier {
  int get amountKobo => switch (this) {
    PriceTier.tier1 => 50000, // ₦500
    PriceTier.tier2 => 100000, // ₦1,000
    PriceTier.tier3 => 200000, // ₦2,000
    PriceTier.tier4 => 500000, // ₦5,000
    PriceTier.tier5 => 1000000, // ₦10,000
  };
}
