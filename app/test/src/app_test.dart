import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:na_vrh/src/core/theme/app_palette.dart';
import 'package:na_vrh/src/home_screen.dart';
import 'package:na_vrh/src/not_found_screen.dart';

import '../helpers/pump_app.dart';

void main() {
  testWidgets('app shows the home screen', (WidgetTester tester) async {
    // given
    // the default location is home

    // when
    await pumpApp(tester);

    // then
    expect(find.byType(HomeScreen), findsOneWidget);
  });

  testWidgets('app sets the title', (WidgetTester tester) async {
    // given
    // the default location is home

    // when
    await pumpApp(tester);

    // then
    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.title, 'na_vrh');
  });

  testWidgets('app uses the light theme', (WidgetTester tester) async {
    // given
    // the default location is home

    // when
    await pumpApp(tester);

    // then
    final context = tester.element(find.byType(HomeScreen));
    expect(Theme.of(context).scaffoldBackgroundColor, AppPalette.light.bg);
  });

  testWidgets('app shows the not found screen for an unknown path', (
    WidgetTester tester,
  ) async {
    // given
    const unknownPath = '/no-such-page';

    // when
    await pumpApp(tester, initialLocation: unknownPath);

    // then
    expect(find.byType(NotFoundScreen), findsOneWidget);
    expect(find.byType(HomeScreen), findsNothing);
  });
}
