import 'package:material_ui/material_ui.dart';
import 'package:na_vrh/src/core/theme/app_dimensions.dart';
import 'package:na_vrh/src/core/theme/app_palette.dart';
import 'package:na_vrh/src/core/widgets/app_button_styles.dart';

enum _Variant { primary, secondary, compact, text, quiet }

/// The app's button. A screen picks a variant through the constructor and does
/// not style Material buttons itself.
///
/// A null [onPressed] disables the button. [leading] and [trailing] are
/// decorative, so a screen reader reads only the [label].
class AppButton extends StatelessWidget {
  /// The one main action of a screen. Fills the width.
  const AppButton.primary({
    super.key,
    required this.label,
    required this.onPressed,
    this.leading,
    this.trailing,
  }) : _variant = _Variant.primary,
       large = false,
       narrow = false,
       small = false,
       expand = false;

  /// The action next to the primary one. Fills the width.
  const AppButton.secondary({
    super.key,
    required this.label,
    required this.onPressed,
    this.leading,
    this.trailing,
    this.large = false,
  }) : _variant = _Variant.secondary,
       narrow = false,
       small = false,
       expand = false;

  /// An action inside a list row.
  const AppButton.compact({
    super.key,
    required this.label,
    required this.onPressed,
    this.leading,
    this.trailing,
    this.narrow = false,
  }) : _variant = _Variant.compact,
       large = false,
       small = false,
       expand = false;

  /// A link-like action.
  const AppButton.text({
    super.key,
    required this.label,
    required this.onPressed,
    this.leading,
    this.trailing,
    this.expand = false,
  }) : _variant = _Variant.text,
       large = false,
       narrow = false,
       small = false;

  /// A low-key action.
  const AppButton.quiet({
    super.key,
    required this.label,
    required this.onPressed,
    this.leading,
    this.trailing,
    this.small = false,
    this.expand = false,
  }) : _variant = _Variant.quiet,
       large = false,
       narrow = false;

  final String label;
  final VoidCallback? onPressed;
  final Widget? leading;
  final Widget? trailing;

  /// Makes a secondary button as easy to hit as a primary one.
  final bool large;

  /// Makes a compact button narrower.
  final bool narrow;

  /// Gives a quiet button smaller text.
  final bool small;

  /// Makes a text or quiet button fill the width.
  final bool expand;

  final _Variant _variant;

  @override
  Widget build(BuildContext context) {
    final style = _style(context);
    final child = _content();

    return switch (_variant) {
      _Variant.primary || _Variant.secondary || _Variant.compact =>
        FilledButton(onPressed: onPressed, style: style, child: child),
      _Variant.text || _Variant.quiet => TextButton(
        onPressed: onPressed,
        style: style,
        child: child,
      ),
    };
  }

  ButtonStyle _style(BuildContext context) {
    final palette = context.palette;
    final textTheme = Theme.of(context).textTheme;

    final style = switch (_variant) {
      _Variant.primary => AppButtonStyles.primary(palette, textTheme),
      _Variant.secondary => AppButtonStyles.secondary(
        palette,
        textTheme,
        large: large,
      ),
      _Variant.compact => AppButtonStyles.compact(
        palette,
        textTheme,
        narrow: narrow,
      ),
      _Variant.text => AppButtonStyles.text(palette, textTheme),
      _Variant.quiet => AppButtonStyles.quiet(palette, textTheme, small: small),
    };

    if (!expand) {
      return style;
    }
    return style.copyWith(
      minimumSize: const WidgetStatePropertyAll(
        Size(double.infinity, AppSizes.tapMin),
      ),
    );
  }

  // The icon size and color come from the button style.
  Widget _content() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: AppSpacing.s2,
      children: [
        if (leading case final leading?) ExcludeSemantics(child: leading),
        // Flexible lets a long label wrap and leaves the icons their size.
        Flexible(child: Text(label, textAlign: TextAlign.center)),
        if (trailing case final trailing?) ExcludeSemantics(child: trailing),
      ],
    );
  }
}
