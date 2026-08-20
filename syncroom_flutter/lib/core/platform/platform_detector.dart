import 'package:flutter/foundation.dart';

/// Central place to branch behavior by platform — see the feature matrix in
/// syncroom_master_prompt.md Section 2. Desktop gets the full DJ experience;
/// mobile/web stay listener-only.
abstract final class PlatformDetector {
  static bool get isWeb => kIsWeb;

  static bool get isDesktop {
    if (kIsWeb) return false;
    return defaultTargetPlatform == TargetPlatform.macOS ||
        defaultTargetPlatform == TargetPlatform.windows ||
        defaultTargetPlatform == TargetPlatform.linux;
  }

  static bool get isMobile {
    if (kIsWeb) return false;
    return defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS;
  }
}
