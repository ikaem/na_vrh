/// Spacing steps on a 4 px base. Mirrors `--space-*` in `tokens.css`.
abstract final class AppSpacing {
  static const double s1 = 4;
  static const double s2 = 8;
  static const double s3 = 12;
  static const double s4 = 16;
  static const double s5 = 20;
  static const double s6 = 24;
  static const double s8 = 32;
}

/// Corner radii. Mirrors `--radius-*` in `tokens.css`.
abstract final class AppRadius {
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double pill = 999;
}

/// Control sizes. Mirrors `--tap-min` and `--btn-primary-h` in `tokens.css`.
abstract final class AppSizes {
  /// The smallest tap target.
  static const double tapMin = 48;

  static const double primaryButtonHeight = 60;
}
