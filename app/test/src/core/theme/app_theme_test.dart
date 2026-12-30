import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:na_vrh/src/core/theme/app_palette.dart';
import 'package:na_vrh/src/core/theme/app_theme.dart';

/// Pumps a `MaterialApp` with [AppTheme.light] and returns the theme a widget
/// below it sees.
Future<ThemeData> _pumpAndReadTheme(WidgetTester tester) async {
  late ThemeData theme;
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light,
      home: Builder(
        builder: (context) {
          theme = Theme.of(context);
          return const SizedBox();
        },
      ),
    ),
  );
  return theme;
}

void main() {
  const palette = AppPalette.light;

  testWidgets('maps the palette to the color scheme', (
    WidgetTester tester,
  ) async {
    // given
    // the light theme

    // when
    final scheme = (await _pumpAndReadTheme(tester)).colorScheme;

    // then
    expect(scheme.brightness, Brightness.light);
    expect(scheme.primary, palette.accent);
    expect(scheme.onPrimary, palette.onAccent);
    expect(scheme.primaryContainer, palette.accentSoft);
    expect(scheme.onPrimaryContainer, palette.onAccentSoft);
    expect(scheme.secondary, palette.warm);
    expect(scheme.onSecondary, Colors.white);
    expect(scheme.secondaryContainer, palette.warmSoft);
    expect(scheme.onSecondaryContainer, palette.onWarmSoft);
    expect(scheme.surface, palette.surface);
    expect(scheme.onSurface, palette.text);
    expect(scheme.onSurfaceVariant, palette.textMuted);
    expect(scheme.outline, palette.border);
    expect(scheme.outlineVariant, palette.divider);
    expect(scheme.error, palette.warm);
    expect(scheme.onError, Colors.white);
  });

  testWidgets('sets the scaffold and focus colors', (
    WidgetTester tester,
  ) async {
    // given
    // the light theme

    // when
    final theme = await _pumpAndReadTheme(tester);

    // then
    expect(theme.scaffoldBackgroundColor, palette.bg);
    expect(theme.focusColor, palette.focus);
  });

  testWidgets('registers the palette', (WidgetTester tester) async {
    // given
    // the light theme

    // when
    final theme = await _pumpAndReadTheme(tester);

    // then
    // read the extension directly: context.palette would fall back to light
    // and hide a missing registration
    expect(theme.extension<AppPalette>(), same(palette));
  });

  testWidgets('has the design type scale', (WidgetTester tester) async {
    // given
    // the light theme

    // when
    final text = (await _pumpAndReadTheme(tester)).textTheme;

    // then
    void expectStyle(
      String slot,
      TextStyle? style,
      double size,
      FontWeight weight,
      double height,
    ) {
      expect(style?.fontSize, size, reason: '$slot size');
      expect(style?.fontWeight, weight, reason: '$slot weight');
      expect(style?.height, height, reason: '$slot line height');
    }

    expectStyle('displayMedium', text.displayMedium, 40, FontWeight.w600, 1.2);
    expectStyle(
      'headlineMedium',
      text.headlineMedium,
      26,
      FontWeight.w700,
      1.2,
    );
    expectStyle('titleLarge', text.titleLarge, 20, FontWeight.w600, 1.2);
    expectStyle('bodyLarge', text.bodyLarge, 17, FontWeight.w400, 1.4);
    expectStyle('bodyMedium', text.bodyMedium, 15, FontWeight.w400, 1.4);
    expectStyle('labelLarge', text.labelLarge, 17, FontWeight.w600, 1.4);
    expectStyle('labelMedium', text.labelMedium, 15, FontWeight.w600, 1.4);
  });
}
