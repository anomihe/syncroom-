import 'package:flutter/widgets.dart';

/// SyncRoom brand palette — dark, immersive, music-first. Dark mode only
/// in v1 (see syncroom_master_prompt.md Section 3).
abstract final class AppColors {
  // Primary brand
  static const Color brand = Color(0xFF6C63FF);
  static const Color brandLight = Color(0xFF9D97FF);
  static const Color brandDark = Color(0xFF3D35CC);

  // Backgrounds
  static const Color bg = Color(0xFF0D0D0D);
  static const Color surface = Color(0xFF1A1A1A);
  static const Color surfaceHigh = Color(0xFF242424);
  static const Color border = Color(0xFF2E2E2E);

  // Text
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFAAAAAA);
  static const Color textMuted = Color(0xFF666666);

  // Accents
  static const Color success = Color(0xFF1DB954);
  static const Color warning = Color(0xFFFFA500);
  static const Color error = Color(0xFFFF4444);
  static const Color live = Color(0xFFFF4444);

  // Speaking glow (avatar border when user is talking)
  static const Color speakingGlow = Color(0xFF1DB954);
}
