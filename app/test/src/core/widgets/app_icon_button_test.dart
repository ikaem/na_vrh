import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:na_vrh/src/core/theme/app_palette.dart';
import 'package:na_vrh/src/core/theme/app_theme.dart';
import 'package:na_vrh/src/core/widgets/app_icon_button.dart';

const String _tooltip = 'Back';

Future<void> _pump(WidgetTester tester, Widget button) {
  return tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(body: Center(child: button)),
    ),
  );
}

AppIconButton _button({VoidCallback? onPressed}) {
  return AppIconButton(
    icon: const Icon(Icons.arrow_back, semanticLabel: 'arrow'),
    tooltip: _tooltip,
    onPressed: onPressed,
  );
}

/// The painted surface of the button.
final Finder _surface = find.descendant(
  of: find.byType(IconButton),
  matching: find.byType(Material),
);

void main() {
  const palette = AppPalette.light;

  testWidgets('is a 48 by 48 circle', (tester) async {
    // given
    final button = _button(onPressed: () {});

    // when
    await _pump(tester, button);

    // then
    expect(tester.getSize(_surface), const Size.square(48));
    expect(tester.widget<Material>(_surface).shape, isA<CircleBorder>());
  });

  testWidgets('calls onPressed once per tap', (tester) async {
    // given
    var taps = 0;
    await _pump(tester, _button(onPressed: () => taps++));

    // when
    await tester.tap(find.byType(AppIconButton));

    // then
    expect(taps, 1);
  });

  testWidgets('is disabled without onPressed', (tester) async {
    // given
    await _pump(tester, _button());

    // when
    await tester.tap(find.byType(AppIconButton));

    // then
    final theme = IconTheme.of(tester.element(find.byIcon(Icons.arrow_back)));
    expect(
      tester.widget<IconButton>(find.byType(IconButton)).onPressed,
      isNull,
    );
    expect(theme.color, palette.textMuted);
  });

  testWidgets('reads only the tooltip to a screen reader', (tester) async {
    // given
    final semantics = tester.ensureSemantics();
    final button = _button(onPressed: () {});

    // when
    await _pump(tester, button);
    final node = tester.getSemantics(find.byType(IconButton));

    // then
    expect(find.bySemanticsLabel(_tooltip), findsOneWidget);
    expect(node.label, _tooltip);
    // A tooltip in the semantics as well would be read a second time.
    expect(node.tooltip, isEmpty);
    semantics.dispose();
  });

  testWidgets('shows the tooltip on a long press', (tester) async {
    // given
    await _pump(tester, _button(onPressed: () {}));

    // when
    await tester.longPress(find.byType(AppIconButton));
    await tester.pumpAndSettle();

    // then
    expect(find.text(_tooltip), findsOneWidget);
  });
}
