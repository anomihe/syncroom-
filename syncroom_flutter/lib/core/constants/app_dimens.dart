/// 4px base spacing unit and border radii from syncroom_master_prompt.md
/// Section 3. All padding/margins should be a multiple of [AppSpacing.unit].
abstract final class AppSpacing {
  static const double unit = 4;
  static const double xs = unit; // 4
  static const double sm = unit * 2; // 8
  static const double md = unit * 4; // 16
  static const double lg = unit * 6; // 24
  static const double xl = unit * 8; // 32
}

abstract final class AppRadius {
  static const double card = 16;
  static const double button = 12;
  static const double chip = 20;
  static const double input = 10;
}
