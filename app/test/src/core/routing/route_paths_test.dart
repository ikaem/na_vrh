import 'package:flutter_test/flutter_test.dart';
import 'package:na_vrh/src/core/routing/route_paths.dart';

void main() {
  group('RoutePaths.expedition', () {
    test('builds the path for a plain id', () {
      // given
      const id = 'abc-123';

      // when
      final path = RoutePaths.expedition(id);

      // then
      expect(path, '/expedition/abc-123');
    });

    test('encodes an id with unsafe characters', () {
      // given
      const id = 'a b/c';

      // when
      final path = RoutePaths.expedition(id);

      // then
      expect(path, '/expedition/a%20b%2Fc');
    });
  });
}
