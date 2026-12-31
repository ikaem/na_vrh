import 'package:material_ui/material_ui.dart';
import 'package:na_vrh/src/core/theme/app_palette.dart';
import 'package:na_vrh/src/core/widgets/app_button_styles.dart';

/// A round button with only an icon, such as Back or More actions.
///
/// The button has no visible text, so [tooltip] is what a screen reader reads
/// and what a long press shows. A null [onPressed] disables the button.
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final Widget icon;
  final String tooltip;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    // Not IconButton.tooltip: that puts the text into the semantic tooltip, not
    // the label. Here the label carries it, and the visual tooltip stays out of
    // the semantics so it is not read twice.
    return Tooltip(
      message: tooltip,
      excludeFromSemantics: true,
      child: IconButton(
        onPressed: onPressed,
        style: AppButtonStyles.icon(context.palette),
        icon: Semantics(
          label: tooltip,
          child: ExcludeSemantics(child: icon),
        ),
      ),
    );
  }
}
