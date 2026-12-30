import 'package:material_ui/material_ui.dart';
import 'package:na_vrh/src/core/theme/app_palette.dart';

/// The app's `ThemeData`, built from [AppPalette].
///
/// Uses the system font, so no font is bundled. Component themes (buttons,
/// cards, inputs) are added next to their widgets.
abstract final class AppTheme {
  /// Line heights, `--lh-tight` and `--lh-body` in `tokens.css`.
  static const double _tight = 1.2;
  static const double _body = 1.4;

  static ThemeData get light {
    const palette = AppPalette.light;

    return ThemeData(
      colorScheme: ColorScheme(
        brightness: Brightness.light,
        primary: palette.accent,
        onPrimary: palette.onAccent,
        primaryContainer: palette.accentSoft,
        onPrimaryContainer: palette.onAccentSoft,
        secondary: palette.warm,
        onSecondary: Colors.white,
        secondaryContainer: palette.warmSoft,
        onSecondaryContainer: palette.onWarmSoft,
        // The design has no error color on purpose (not reaching a peak is not
        // an error), so errors use warm. Do not invent a red.
        error: palette.warm,
        onError: Colors.white,
        surface: palette.surface,
        onSurface: palette.text,
        onSurfaceVariant: palette.textMuted,
        outline: palette.border,
        outlineVariant: palette.divider,
      ),
      scaffoldBackgroundColor: palette.bg,
      focusColor: palette.focus,
      extensions: const [palette],
      textTheme: const TextTheme(
        // Elapsed time.
        displayMedium: TextStyle(
          fontSize: 40,
          fontWeight: FontWeight.w600,
          height: _tight,
        ),
        // Screen and dialog titles.
        headlineMedium: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w700,
          height: _tight,
        ),
        // Top bar title, card heading.
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          height: _tight,
        ),
        // Body text, the default.
        bodyLarge: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w400,
          height: _body,
        ),
        // Captions, secondary text.
        bodyMedium: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w400,
          height: _body,
        ),
        // Button labels.
        labelLarge: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w600,
          height: _body,
        ),
        // Chips and small labels.
        labelMedium: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          height: _body,
        ),
      ),
    );
  }
}
