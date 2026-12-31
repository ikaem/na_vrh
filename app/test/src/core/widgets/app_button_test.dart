import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:na_vrh/src/core/theme/app_palette.dart';
import 'package:na_vrh/src/core/theme/app_theme.dart';
import 'package:na_vrh/src/core/widgets/app_button.dart';

const double _width = 300;
const String _short = 'Go';
const String _long =
    'Keep going until you have reached the very top of the highest mountain';

/// Pumps [button] in a column that is [_width] wide.
Future<void> _pump(WidgetTester tester, Widget button) {
  return tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(
        body: Center(
          child: SizedBox(
            width: _width,
            child: Column(mainAxisSize: MainAxisSize.min, children: [button]),
          ),
        ),
      ),
    ),
  );
}

/// The Material button that an [AppButton] builds.
final Finder _materialButton = find.byWidgetPredicate(
  (widget) => widget is FilledButton || widget is TextButton,
);

typedef _Build = AppButton Function(String label, VoidCallback? onPressed);

void main() {
  const palette = AppPalette.light;

  final constructors = <String, _Build>{
    'primary': (label, onPressed) =>
        AppButton.primary(label: label, onPressed: onPressed),
    'secondary': (label, onPressed) =>
        AppButton.secondary(label: label, onPressed: onPressed),
    'compact': (label, onPressed) =>
        AppButton.compact(label: label, onPressed: onPressed),
    'text': (label, onPressed) =>
        AppButton.text(label: label, onPressed: onPressed),
    'quiet': (label, onPressed) =>
        AppButton.quiet(label: label, onPressed: onPressed),
  };

  for (final MapEntry(key: name, value: build) in constructors.entries) {
    testWidgets('$name calls onPressed once per tap', (tester) async {
      // given
      var taps = 0;
      await _pump(tester, build(_short, () => taps++));

      // when
      await tester.tap(_materialButton);

      // then
      expect(taps, 1);
    });

    testWidgets('$name is disabled without onPressed', (tester) async {
      // given
      await _pump(tester, build(_short, null));

      // when
      await tester.tap(_materialButton);

      // then
      final button = tester.widget<ButtonStyleButton>(_materialButton);
      expect(button.enabled, isFalse);
    });
  }

  // A null width means "as wide as the content".
  final sizes = <({String name, _Build build, double? width, double height})>[
    (
      name: 'primary',
      build: constructors['primary']!,
      width: _width,
      height: 60,
    ),
    (
      name: 'secondary',
      build: constructors['secondary']!,
      width: _width,
      height: 56,
    ),
    (
      name: 'secondary large',
      build: (label, onPressed) =>
          AppButton.secondary(label: label, onPressed: onPressed, large: true),
      width: _width,
      height: 60,
    ),
    (name: 'compact', build: constructors['compact']!, width: 96, height: 48),
    (
      name: 'compact narrow',
      build: (label, onPressed) =>
          AppButton.compact(label: label, onPressed: onPressed, narrow: true),
      width: 76,
      height: 48,
    ),
    (name: 'text', build: constructors['text']!, width: null, height: 48),
    (
      name: 'text expanded',
      build: (label, onPressed) =>
          AppButton.text(label: label, onPressed: onPressed, expand: true),
      width: _width,
      height: 48,
    ),
    (name: 'quiet', build: constructors['quiet']!, width: null, height: 48),
    (
      name: 'quiet small expanded',
      build: (label, onPressed) => AppButton.quiet(
        label: label,
        onPressed: onPressed,
        small: true,
        expand: true,
      ),
      width: _width,
      height: 48,
    ),
  ];

  for (final variant in sizes) {
    testWidgets('${variant.name} has its size with a short label', (
      tester,
    ) async {
      // given
      final button = variant.build(_short, () {});

      // when
      await _pump(tester, button);
      final size = tester.getSize(_materialButton);

      // then
      expect(size.height, variant.height);
      if (variant.width case final width?) {
        expect(size.width, width);
      } else {
        expect(size.width, inInclusiveRange(48, _width - 1));
      }
    });

    testWidgets('${variant.name} grows taller with a long label', (
      tester,
    ) async {
      // given
      final button = variant.build(_long, () {});

      // when
      await _pump(tester, button);
      final size = tester.getSize(_materialButton);

      // then
      expect(size.height, greaterThan(variant.height));
      expect(size.width, lessThanOrEqualTo(_width));
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('shows leading and trailing in the label color at 24 px', (
    tester,
  ) async {
    // given
    final button = AppButton.primary(
      label: _short,
      onPressed: () {},
      leading: const Icon(Icons.add),
      trailing: const Icon(Icons.chevron_right),
    );

    // when
    await _pump(tester, button);

    // then
    for (final icon in [Icons.add, Icons.chevron_right]) {
      final theme = IconTheme.of(tester.element(find.byIcon(icon)));
      expect(theme.color, palette.onAccent);
      expect(theme.size, 24);
    }
    final label = tester.getRect(find.text(_short));
    expect(label.left - tester.getRect(find.byIcon(Icons.add)).right, 8);
    expect(
      tester.getRect(find.byIcon(Icons.chevron_right)).left - label.right,
      8,
    );
  });

  testWidgets('keeps the icon size next to a long label', (tester) async {
    // given
    final button = AppButton.primary(
      label: _long,
      onPressed: () {},
      leading: const Icon(Icons.add),
    );

    // when
    await _pump(tester, button);

    // then
    expect(tester.getSize(find.byIcon(Icons.add)), const Size.square(24));
  });

  testWidgets('reads only the label to a screen reader', (tester) async {
    // given
    final semantics = tester.ensureSemantics();
    final button = AppButton.primary(
      label: _short,
      onPressed: () {},
      leading: const Icon(Icons.add, semanticLabel: 'plus'),
      trailing: const Icon(Icons.chevron_right, semanticLabel: 'arrow'),
    );

    // when
    await _pump(tester, button);

    // then
    expect(tester.getSemantics(_materialButton).label, _short);
    semantics.dispose();
  });

  testWidgets('paints a disabled primary button in the disabled colors', (
    tester,
  ) async {
    // given
    const button = AppButton.primary(label: _short, onPressed: null);

    // when
    await _pump(tester, button);

    // then
    final material = tester.widget<Material>(
      find.descendant(of: _materialButton, matching: find.byType(Material)),
    );
    final label = DefaultTextStyle.of(tester.element(find.text(_short))).style;
    expect(material.color, palette.divider);
    expect(label.color, palette.textMuted);
  });
}
