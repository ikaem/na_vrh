import 'package:material_ui/material_ui.dart';
import 'package:na_vrh/src/core/theme/app_dimensions.dart';
import 'package:na_vrh/src/core/theme/app_palette.dart';

/// The `ButtonStyle` of every button variant, mirroring the buttons of
/// `project/design/shared/components.css`.
abstract final class AppButtonStyles {
  /// The one main action of a screen.
  static ButtonStyle primary(AppPalette palette, TextTheme textTheme) {
    return _filled(
      palette,
      fill: palette.accent,
      label: palette.onAccent,
      textStyle: textTheme.titleLarge,
      minimumSize: const Size(double.infinity, AppSizes.primaryButtonHeight),
    );
  }

  /// The outlined action next to the primary one. [large] makes it as easy to
  /// hit as the primary button.
  static ButtonStyle secondary(
    AppPalette palette,
    TextTheme textTheme, {
    bool large = false,
  }) {
    return _filled(
      palette,
      fill: palette.surface,
      label: palette.text,
      textStyle: large ? textTheme.titleLarge : textTheme.labelLarge,
      minimumSize: Size(
        double.infinity,
        large ? AppSizes.primaryButtonHeight : AppSizes.secondaryButtonHeight,
      ),
      border: BorderSide(color: palette.border, width: AppSizes.border),
    );
  }

  /// An action inside a list row. [narrow] leaves more room for the row text.
  static ButtonStyle compact(
    AppPalette palette,
    TextTheme textTheme, {
    bool narrow = false,
  }) {
    return _filled(
      palette,
      fill: palette.accentSoft,
      label: palette.onAccentSoft,
      textStyle: textTheme.labelLarge,
      minimumSize: Size(
        narrow
            ? AppSizes.narrowCompactButtonWidth
            : AppSizes.compactButtonWidth,
        AppSizes.tapMin,
      ),
      horizontalPadding: narrow ? AppSpacing.s3 : AppSpacing.s5,
    );
  }

  /// A link-like action.
  static ButtonStyle text(AppPalette palette, TextTheme textTheme) {
    return _bare(
      palette,
      label: palette.accent,
      textStyle: textTheme.labelLarge,
      horizontalPadding: AppSpacing.s2,
    );
  }

  /// A low-key action, underlined so it reads as a button without color.
  static ButtonStyle quiet(
    AppPalette palette,
    TextTheme textTheme, {
    bool small = false,
  }) {
    final textStyle = small ? textTheme.bodyMedium : textTheme.labelLarge;

    return _bare(
      palette,
      label: palette.text,
      textStyle: textStyle?.copyWith(
        decoration: TextDecoration.underline,
        decorationThickness: AppSizes.underlineThickness,
      ),
      horizontalPadding: AppSpacing.s5,
    );
  }

  /// The round icon button.
  static ButtonStyle icon(AppPalette palette) {
    const size = Size.square(AppSizes.tapMin);
    final border = BorderSide(
      color: palette.border,
      width: AppSizes.borderThin,
    );

    return _style(
      palette,
      fill: palette.surface,
      disabledFill: palette.surface,
      label: palette.text,
      border: border,
      disabledBorder: border,
      minimumSize: size,
      padding: EdgeInsets.zero,
      shape: const CircleBorder(),
    ).copyWith(fixedSize: const WidgetStatePropertyAll(size));
  }

  /// A button with a fill: primary, secondary and compact.
  static ButtonStyle _filled(
    AppPalette palette, {
    required Color fill,
    required Color label,
    required TextStyle? textStyle,
    required Size minimumSize,
    BorderSide border = BorderSide.none,
    double horizontalPadding = AppSpacing.s5,
  }) {
    return _style(
      palette,
      fill: fill,
      disabledFill: palette.divider,
      label: label,
      border: border,
      disabledBorder: BorderSide(color: palette.border, width: AppSizes.border),
      minimumSize: minimumSize,
      padding: _padding(horizontalPadding),
      textStyle: textStyle,
    );
  }

  /// A button with no fill and no border: text and quiet.
  static ButtonStyle _bare(
    AppPalette palette, {
    required Color label,
    required TextStyle? textStyle,
    required double horizontalPadding,
  }) {
    return _style(
      palette,
      fill: Colors.transparent,
      disabledFill: Colors.transparent,
      label: label,
      border: BorderSide.none,
      disabledBorder: BorderSide.none,
      minimumSize: const Size.square(AppSizes.tapMin),
      padding: _padding(horizontalPadding),
      textStyle: textStyle,
    );
  }

  // The vertical padding keeps a label that wraps off the edges. A single line
  // stays within the minimum height.
  static EdgeInsets _padding(double horizontal) {
    return EdgeInsets.symmetric(
      horizontal: horizontal,
      vertical: AppSpacing.s2,
    );
  }

  /// What every variant shares.
  static ButtonStyle _style(
    AppPalette palette, {
    required Color fill,
    required Color disabledFill,
    required Color label,
    required BorderSide border,
    required BorderSide disabledBorder,
    required Size minimumSize,
    required EdgeInsets padding,
    OutlinedBorder shape = const StadiumBorder(),
    TextStyle? textStyle,
  }) {
    final foreground = WidgetStateProperty.resolveWith(
      (states) =>
          states.contains(WidgetState.disabled) ? palette.textMuted : label,
    );

    return ButtonStyle(
      backgroundColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.disabled) ? disabledFill : fill,
      ),
      foregroundColor: foreground,
      // Without this, Material's default icon color wins over the label color.
      iconColor: foreground,
      // Material's standard hover and press tint, based on the label color.
      overlayColor: TextButton.styleFrom(foregroundColor: label).overlayColor,
      side: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.focused)) {
          return BorderSide(color: palette.focus, width: AppSizes.focusRing);
        }
        return states.contains(WidgetState.disabled) ? disabledBorder : border;
      }),
      // The underline of the quiet button must follow the label color, also
      // when disabled. The theme's text styles carry their own underline color.
      textStyle: WidgetStateProperty.resolveWith(
        (states) =>
            textStyle?.copyWith(decorationColor: foreground.resolve(states)),
      ),
      minimumSize: WidgetStatePropertyAll(minimumSize),
      padding: WidgetStatePropertyAll(padding),
      shape: WidgetStatePropertyAll(shape),
      iconSize: const WidgetStatePropertyAll(AppSizes.icon),
      elevation: const WidgetStatePropertyAll(0),
      shadowColor: const WidgetStatePropertyAll(Colors.transparent),
      // The design sizes hold on every platform.
      visualDensity: VisualDensity.standard,
    );
  }
}
