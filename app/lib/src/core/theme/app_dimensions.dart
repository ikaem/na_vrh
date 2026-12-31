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

/// Control sizes. [tapMin] and [primaryButtonHeight] mirror `--tap-min` and
/// `--btn-primary-h` in `tokens.css`, the others mirror values written in
/// `components.css`.
abstract final class AppSizes {
  /// The smallest tap target.
  static const double tapMin = 48;

  static const double primaryButtonHeight = 60;
  static const double secondaryButtonHeight = 56;

  static const double compactButtonWidth = 96;

  /// A compact button in a row that leaves more room for the text.
  static const double narrowCompactButtonWidth = 76;

  /// An icon inside a button.
  static const double icon = 24;

  /// The border of a round icon button.
  static const double borderThin = 1;

  /// The border of an outlined or disabled button.
  static const double border = 2;

  static const double focusRing = 3;

  static const double underlineThickness = 1.5;
}
