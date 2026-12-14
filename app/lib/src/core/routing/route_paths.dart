/// Plain path strings and builders for every route in the app.
///
/// Features navigate with these instead of importing the router, which avoids
/// circular imports between features and the app layer.
abstract final class RoutePaths {
  static const home = '/';

  /// The pattern the router registers. Use [expedition] to build a real path.
  static const expeditionPattern = '/expedition/:id';

  static String expedition(String id) =>
      '/expedition/${Uri.encodeComponent(id)}';
}
