import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:na_vrh/src/core/theme/app_palette.dart';
import 'package:na_vrh/src/core/theme/app_theme.dart';
import 'package:na_vrh/src/core/widgets/app_button_styles.dart';

/// What a style looks like in one set of states, per the table of ticket 16.2.
typedef _Look = ({Color fill, Color label, BorderSide border});

/// Reads what [style] looks like in [states]. The icon color must always match
/// the label color, so it is checked here.
_Look _lookOf(ButtonStyle style, Set<WidgetState> states) {
  final label = style.foregroundColor!.resolve(states)!;
  expect(style.iconColor?.resolve(states), label, reason: 'states $states');

  return (
    fill: style.backgroundColor!.resolve(states)!,
    label: label,
    border: style.side!.resolve(states)!,
  );
}

void main() {
  const palette = AppPalette.light;
  final textTheme = AppTheme.light.textTheme;

  const none = Colors.transparent;
  final focusRing = BorderSide(color: palette.focus, width: 3);
  final outline = BorderSide(color: palette.border, width: 2);
  final hairline = BorderSide(color: palette.border);
  final filledDisabled = (
    fill: palette.divider,
    label: palette.textMuted,
    border: outline,
  );
  final bareDisabled = (
    fill: none,
    label: palette.textMuted,
    border: BorderSide.none,
  );

  final variants =
      <
        ({
          String name,
          ButtonStyle style,
          _Look normal,
          _Look disabled,
          Size minimumSize,
          double padding,
          TextStyle? textStyle,
          bool underlined,
        })
      >[
        (
          name: 'primary',
          style: AppButtonStyles.primary(palette, textTheme),
          normal: (
            fill: palette.accent,
            label: palette.onAccent,
            border: BorderSide.none,
          ),
          disabled: filledDisabled,
          minimumSize: const Size(double.infinity, 60),
          padding: 20,
          textStyle: textTheme.titleLarge,
          underlined: false,
        ),
        (
          name: 'secondary',
          style: AppButtonStyles.secondary(palette, textTheme),
          normal: (fill: palette.surface, label: palette.text, border: outline),
          disabled: filledDisabled,
          minimumSize: const Size(double.infinity, 56),
          padding: 20,
          textStyle: textTheme.labelLarge,
          underlined: false,
        ),
        (
          name: 'secondary large',
          style: AppButtonStyles.secondary(palette, textTheme, large: true),
          normal: (fill: palette.surface, label: palette.text, border: outline),
          disabled: filledDisabled,
          minimumSize: const Size(double.infinity, 60),
          padding: 20,
          textStyle: textTheme.titleLarge,
          underlined: false,
        ),
        (
          name: 'compact',
          style: AppButtonStyles.compact(palette, textTheme),
          normal: (
            fill: palette.accentSoft,
            label: palette.onAccentSoft,
            border: BorderSide.none,
          ),
          disabled: filledDisabled,
          minimumSize: const Size(96, 48),
          padding: 20,
          textStyle: textTheme.labelLarge,
          underlined: false,
        ),
        (
          name: 'compact narrow',
          style: AppButtonStyles.compact(palette, textTheme, narrow: true),
          normal: (
            fill: palette.accentSoft,
            label: palette.onAccentSoft,
            border: BorderSide.none,
          ),
          disabled: filledDisabled,
          minimumSize: const Size(76, 48),
          padding: 12,
          textStyle: textTheme.labelLarge,
          underlined: false,
        ),
        (
          name: 'text',
          style: AppButtonStyles.text(palette, textTheme),
          normal: (fill: none, label: palette.accent, border: BorderSide.none),
          disabled: bareDisabled,
          minimumSize: const Size(48, 48),
          padding: 8,
          textStyle: textTheme.labelLarge,
          underlined: false,
        ),
        (
          name: 'quiet',
          style: AppButtonStyles.quiet(palette, textTheme),
          normal: (fill: none, label: palette.text, border: BorderSide.none),
          disabled: bareDisabled,
          minimumSize: const Size(48, 48),
          padding: 20,
          textStyle: textTheme.labelLarge,
          underlined: true,
        ),
        (
          name: 'quiet small',
          style: AppButtonStyles.quiet(palette, textTheme, small: true),
          normal: (fill: none, label: palette.text, border: BorderSide.none),
          disabled: bareDisabled,
          minimumSize: const Size(48, 48),
          padding: 20,
          textStyle: textTheme.bodyMedium,
          underlined: true,
        ),
      ];

  for (final variant in variants) {
    group(variant.name, () {
      final style = variant.style;

      test('has the colors and border in each state', () {
        // given
        final focused = (
          fill: variant.normal.fill,
          label: variant.normal.label,
          border: focusRing,
        );

        // when
        final normalLook = _lookOf(style, {});
        final disabledLook = _lookOf(style, {WidgetState.disabled});
        final focusedLook = _lookOf(style, {WidgetState.focused});

        // then
        expect(normalLook, variant.normal);
        expect(disabledLook, variant.disabled);
        expect(focusedLook, focused);
      });

      test('has the size, shape and no shadow', () {
        // given
        const states = <WidgetState>{};

        // when
        final minimumSize = style.minimumSize?.resolve(states);
        final padding = style.padding?.resolve(states);

        // then
        expect(minimumSize, variant.minimumSize);
        expect(
          padding,
          EdgeInsets.symmetric(horizontal: variant.padding, vertical: 8),
        );
        expect(style.shape?.resolve(states), const StadiumBorder());
        expect(style.elevation?.resolve(states), 0);
        expect(style.shadowColor?.resolve(states), Colors.transparent);
        expect(style.iconSize?.resolve(states), 24);
        expect(style.visualDensity, VisualDensity.standard);
      });

      if (variant.underlined) {
        test('underlines in the label color in each state', () {
          // given
          const enabled = <WidgetState>{};
          const disabled = {WidgetState.disabled};

          // when
          final enabledStyle = style.textStyle!.resolve(enabled)!;
          final disabledStyle = style.textStyle!.resolve(disabled)!;

          // then
          expect(enabledStyle.decorationColor, variant.normal.label);
          expect(disabledStyle.decorationColor, variant.disabled.label);
        });
      }

      test('has the text style', () {
        // given
        final expected = variant.textStyle!;

        // when
        final actual = style.textStyle!.resolve({})!;

        // then
        expect(actual.fontSize, expected.fontSize);
        expect(actual.fontWeight, expected.fontWeight);
        expect(
          actual.decoration,
          variant.underlined ? TextDecoration.underline : expected.decoration,
        );
        expect(actual.decorationThickness, variant.underlined ? 1.5 : null);
      });
    });
  }

  group('icon', () {
    final style = AppButtonStyles.icon(palette);

    test('has the colors and border in each state', () {
      // given
      final normal = (
        fill: palette.surface,
        label: palette.text,
        border: hairline,
      );
      final disabled = (
        fill: palette.surface,
        label: palette.textMuted,
        border: hairline,
      );
      final focused = (
        fill: palette.surface,
        label: palette.text,
        border: focusRing,
      );

      // when
      final normalLook = _lookOf(style, {});
      final disabledLook = _lookOf(style, {WidgetState.disabled});
      final focusedLook = _lookOf(style, {WidgetState.focused});

      // then
      expect(normalLook, normal);
      expect(disabledLook, disabled);
      expect(focusedLook, focused);
    });

    test('is a 48 by 48 circle with no shadow', () {
      // given
      const states = <WidgetState>{};

      // when
      final shape = style.shape?.resolve(states);

      // then
      expect(shape, const CircleBorder());
      expect(style.fixedSize?.resolve(states), const Size(48, 48));
      expect(style.minimumSize?.resolve(states), const Size(48, 48));
      expect(style.padding?.resolve(states), EdgeInsets.zero);
      expect(style.elevation?.resolve(states), 0);
      expect(style.shadowColor?.resolve(states), Colors.transparent);
      expect(style.iconSize?.resolve(states), 24);
      expect(style.visualDensity, VisualDensity.standard);
    });
  });
}
