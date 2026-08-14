/// Consistent spacing scale, replacing the freeform SizedBox values that
/// were scattered across the original screens (8, 10, 12, 14, 16, 18, 20,
/// 25, 26, 30, 40 all appeared with no shared meaning).
class AppSpacing {
  AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double huge = 40;

  /// Standard horizontal screen padding.
  static const double screenPadding = 20;
}
