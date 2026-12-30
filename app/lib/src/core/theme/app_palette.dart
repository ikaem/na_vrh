import 'package:material_ui/material_ui.dart';

/// The app's colors, mirroring the color variables of
/// `project/design/shared/tokens.css`. If one changes, change both.
///
/// `--check-color` is the same as [onAccent], so it has no field of its own.
// Objects never change after creation. The analyzer warns about non-final fields.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.bg,
    required this.surface,
    required this.panel,
    required this.border,
    required this.divider,
    required this.text,
    required this.textMuted,
    required this.accent,
    required this.onAccent,
    required this.accentSoft,
    required this.onAccentSoft,
    required this.warm,
    required this.warmSoft,
    required this.onWarmSoft,
    required this.focus,
  });

  /// The approved light look.
  // No dark palette on purpose: no dark look has been chosen. Adding one means a
  // second palette and theme, with no widget changes.
  static const AppPalette light = AppPalette(
    bg: Color(0xFFF3F1EC),
    surface: Color(0xFFFFFFFF),
    panel: Color(0xFFF6F4EF),
    border: Color(0xFFE2DED3),
    divider: Color(0xFFECE9E1),
    text: Color(0xFF2B2F2C),
    textMuted: Color(0xFF626861),
    accent: Color(0xFF4A6B58),
    onAccent: Color(0xFFFFFFFF),
    accentSoft: Color(0xFFE4EBE5),
    onAccentSoft: Color(0xFF3A5646),
    warm: Color(0xFFA35A2E),
    warmSoft: Color(0xFFF4E6DC),
    onWarmSoft: Color(0xFF7B4222),
    focus: Color(0xFF0B57D0),
  );

  /// Screen canvas.
  final Color bg;

  /// Cards.
  final Color surface;

  /// Inset panel inside a card.
  final Color panel;

  final Color border;
  final Color divider;
  final Color text;
  final Color textMuted;

  /// Muted sage.
  final Color accent;
  final Color onAccent;

  /// Tiles and tonal buttons.
  final Color accentSoft;
  final Color onAccentSoft;

  /// Muted terracotta, for "on the way" and missed trips.
  final Color warm;
  final Color warmSoft;
  final Color onWarmSoft;

  /// Focus ring.
  final Color focus;

  // A copy with some colors swapped. Nothing calls it yet, but ThemeExtension
  // requires it.
  @override
  AppPalette copyWith({
    Color? bg,
    Color? surface,
    Color? panel,
    Color? border,
    Color? divider,
    Color? text,
    Color? textMuted,
    Color? accent,
    Color? onAccent,
    Color? accentSoft,
    Color? onAccentSoft,
    Color? warm,
    Color? warmSoft,
    Color? onWarmSoft,
    Color? focus,
  }) {
    return AppPalette(
      bg: bg ?? this.bg,
      surface: surface ?? this.surface,
      panel: panel ?? this.panel,
      border: border ?? this.border,
      divider: divider ?? this.divider,
      text: text ?? this.text,
      textMuted: textMuted ?? this.textMuted,
      accent: accent ?? this.accent,
      onAccent: onAccent ?? this.onAccent,
      accentSoft: accentSoft ?? this.accentSoft,
      onAccentSoft: onAccentSoft ?? this.onAccentSoft,
      warm: warm ?? this.warm,
      warmSoft: warmSoft ?? this.warmSoft,
      onWarmSoft: onWarmSoft ?? this.onWarmSoft,
      focus: focus ?? this.focus,
    );
  }

  // Linear interpolation: blends two palettes, t = 0 is this one and t = 1 is
  // the other. Flutter calls it to fade colors when the theme changes.
  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) {
      return this;
    }
    return AppPalette(
      bg: Color.lerp(bg, other.bg, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      panel: Color.lerp(panel, other.panel, t)!,
      border: Color.lerp(border, other.border, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      text: Color.lerp(text, other.text, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t)!,
      onAccentSoft: Color.lerp(onAccentSoft, other.onAccentSoft, t)!,
      warm: Color.lerp(warm, other.warm, t)!,
      warmSoft: Color.lerp(warmSoft, other.warmSoft, t)!,
      onWarmSoft: Color.lerp(onWarmSoft, other.onWarmSoft, t)!,
      focus: Color.lerp(focus, other.focus, t)!,
    );
  }
}

/// Reads the palette from the theme.
extension AppPaletteContext on BuildContext {
  /// The theme's [AppPalette], or [AppPalette.light] if none is registered, so
  /// that a widget also works in a bare `MaterialApp` in a test.
  // The palette travels inside ThemeData, and Theme is built on an inherited
  // widget. The type in extension<AppPalette>() is the lookup key.
  AppPalette get palette =>
      Theme.of(this).extension<AppPalette>() ?? AppPalette.light;
}
