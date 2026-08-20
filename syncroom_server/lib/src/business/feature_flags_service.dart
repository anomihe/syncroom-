import 'dart:io';

/// Server-side feature flags — see syncroom_master_prompt.md Section 20.
/// Backed by plain env vars so flipping one is a deploy-config change, not a
/// code change: set `PAYMENTS_ENABLED=true` in the environment and restart.
class FeatureFlagsService {
  const FeatureFlagsService();

  /// All payment models, endpoints, and UI screens are built but stay
  /// disabled until this flips — see [RoomPayment]'s doc comment and
  /// Section 20 ("provisioned, inactive at launch").
  bool get paymentsEnabled => _flag('PAYMENTS_ENABLED');

  bool _flag(String key, {bool defaultValue = false}) {
    final value = Platform.environment[key];
    if (value == null) return defaultValue;
    return value.toLowerCase() == 'true';
  }
}
