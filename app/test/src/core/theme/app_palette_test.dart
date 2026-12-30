import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:na_vrh/src/core/theme/app_palette.dart';

import '../../../helpers/contrast.dart';

/// A foreground and background pair the design uses, with its measured ratio.
typedef _Pair = ({
  String name,
  Color foreground,
  Color background,
  double minimum,
  double measured,
});

_Pair _pair(
  String name,
  Color foreground,
  Color background,
  double measured, {
  double minimum = 4.5,
}) => (
  name: name,
  foreground: foreground,
  background: background,
  minimum: minimum,
  measured: measured,
);

/// Every color of [palette], to compare two palettes field by field.
List<Color> _colorsOf(AppPalette palette) => [
  palette.bg,
  palette.surface,
  palette.panel,
  palette.border,
  palette.divider,
  palette.text,
  palette.textMuted,
  palette.accent,
  palette.onAccent,
  palette.accentSoft,
  palette.onAccentSoft,
  palette.warm,
  palette.warmSoft,
  palette.onWarmSoft,
  palette.focus,
];

/// A palette that differs from [AppPalette.light] in every field.
const _other = AppPalette(
  bg: Color(0xFF000001),
  surface: Color(0xFF000002),
  panel: Color(0xFF000003),
  border: Color(0xFF000004),
  divider: Color(0xFF000005),
  text: Color(0xFF000006),
  textMuted: Color(0xFF000007),
  accent: Color(0xFF000008),
  onAccent: Color(0xFF000009),
  accentSoft: Color(0xFF00000A),
  onAccentSoft: Color(0xFF00000B),
  warm: Color(0xFF00000C),
  warmSoft: Color(0xFF00000D),
  onWarmSoft: Color(0xFF00000E),
  focus: Color(0xFF00000F),
);

Future<AppPalette> _pumpAndReadPalette(
  WidgetTester tester, {
  ThemeData? theme,
}) async {
  late AppPalette palette;
  await tester.pumpWidget(
    MaterialApp(
      theme: theme,
      home: Builder(
        builder: (context) {
          palette = context.palette;
          return const SizedBox();
        },
      ),
    ),
  );
  return palette;
}

void main() {
  group('AppPalette.light contrast', () {
    const p = AppPalette.light;
    final pairs = [
      _pair('text on surface', p.text, p.surface, 13.59),
      _pair('text on bg', p.text, p.bg, 12.04),
      _pair('text on panel', p.text, p.panel, 12.36),
      _pair('text on divider', p.text, p.divider, 11.20),
      _pair('text on accentSoft', p.text, p.accentSoft, 11.20),
      _pair('textMuted on surface', p.textMuted, p.surface, 5.72),
      _pair('textMuted on bg', p.textMuted, p.bg, 5.07),
      _pair('textMuted on panel', p.textMuted, p.panel, 5.20),
      _pair('textMuted on divider', p.textMuted, p.divider, 4.71),
      _pair('onAccent on accent', p.onAccent, p.accent, 5.94),
      _pair('onAccentSoft on accentSoft', p.onAccentSoft, p.accentSoft, 6.66),
      _pair('accent on surface', p.accent, p.surface, 5.94),
      _pair('accent on bg', p.accent, p.bg, 5.26),
      _pair('accent on panel', p.accent, p.panel, 5.40),
      _pair('warm on surface', p.warm, p.surface, 5.17),
      _pair('warm on bg', p.warm, p.bg, 4.58),
      _pair('warm on panel', p.warm, p.panel, 4.71),
      _pair('onWarmSoft on warmSoft', p.onWarmSoft, p.warmSoft, 6.50),
      // A focus ring, not text, so 3 to 1 is enough.
      _pair('focus on surface', p.focus, p.surface, 6.39, minimum: 3),
    ];

    for (final pair in pairs) {
      test('${pair.name} is readable and unchanged', () {
        // given
        final (:name, :foreground, :background, :minimum, :measured) = pair;

        // when
        final ratio = contrastRatio(foreground, background);

        // then
        expect(ratio, greaterThanOrEqualTo(minimum), reason: name);
        expect(ratio, closeTo(measured, 0.02), reason: name);
      });
    }
  });

  testWidgets('context.palette returns the registered palette', (
    WidgetTester tester,
  ) async {
    // given
    final theme = ThemeData(extensions: const [_other]);

    // when
    final palette = await _pumpAndReadPalette(tester, theme: theme);

    // then
    expect(palette, same(_other));
  });

  testWidgets('context.palette falls back to light when none is registered', (
    WidgetTester tester,
  ) async {
    // given
    // a MaterialApp without the extension

    // when
    final palette = await _pumpAndReadPalette(tester);

    // then
    expect(palette, same(AppPalette.light));
  });

  test('lerp at 0 and 1 returns the two ends', () {
    // given
    const from = AppPalette.light;

    // when
    final start = from.lerp(_other, 0);
    final end = from.lerp(_other, 1);

    // then
    expect(_colorsOf(start), _colorsOf(from));
    expect(_colorsOf(end), _colorsOf(_other));
  });

  test('copyWith changes only the field given', () {
    // given
    const original = AppPalette.light;
    const newAccent = Color(0xFF123456);

    // when
    final copy = original.copyWith(accent: newAccent);

    // then
    final expected = _colorsOf(original);
    expected[expected.indexOf(original.accent)] = newAccent;
    expect(_colorsOf(copy), expected);
  });
}
