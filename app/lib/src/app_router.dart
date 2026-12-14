import 'package:go_router/go_router.dart';
import 'package:na_vrh/src/core/routing/route_paths.dart';
import 'package:na_vrh/src/home_screen.dart';
import 'package:na_vrh/src/not_found_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

/// Builds the app's router. Tests call this with another [initialLocation].
GoRouter createAppRouter({String initialLocation = RoutePaths.home}) {
  return GoRouter(
    initialLocation: initialLocation,
    routes: [
      GoRoute(
        path: RoutePaths.home,
        builder: (context, state) => const HomeScreen(),
      ),
    ],
    errorBuilder: (context, state) => const NotFoundScreen(),
  );
}

/// Kept alive because a router must live as long as the app.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) => createAppRouter();
