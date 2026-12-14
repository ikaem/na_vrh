import 'package:flutter_riverpod/flutter_riverpod.dart';
// `Override` is not exported from flutter_riverpod.dart in Riverpod 3.
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:na_vrh/src/app.dart';
import 'package:na_vrh/src/app_router.dart';
import 'package:na_vrh/src/core/routing/route_paths.dart';

/// Pumps [NaVrhApp] in a [ProviderScope], starting at [initialLocation].
Future<void> pumpApp(
  WidgetTester tester, {
  String initialLocation = RoutePaths.home,
  List<Override> overrides = const [],
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        appRouterProvider.overrideWithValue(
          createAppRouter(initialLocation: initialLocation),
        ),
        ...overrides,
      ],
      child: const NaVrhApp(),
    ),
  );
  await tester.pumpAndSettle();
}
