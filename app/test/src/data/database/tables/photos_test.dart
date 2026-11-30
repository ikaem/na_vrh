import 'package:drift/drift.dart' show OrderingTerm;
import 'package:flutter_test/flutter_test.dart';
import 'package:na_vrh/src/data/database/app_database.dart';

import '../../../../helpers/database_fixtures.dart';
import '../../../../helpers/in_memory_database.dart';

PhotoRow photo(
  String id, {
  String expeditionId = 'expedition-1',
  String? routeId,
  DateTime? takenAt,
  String? caption,
}) => PhotoRow(
  id: id,
  expeditionId: expeditionId,
  routeId: routeId,
  filePath: 'photos/$id.jpg',
  takenAt: takenAt,
  caption: caption,
);

void main() {
  group('Photos table', () {
    test('round-trips an expedition-level and a route-level photo', () async {
      // given
      final db = createInMemoryDatabase();
      addTearDown(db.close);
      await insertExpedition(db);
      await insertRoute(db);
      final rows = [
        photo('p1'),
        photo(
          'p2',
          routeId: 'route-1',
          takenAt: DateTime.utc(2026, 1, 3, 10, 15, 30),
          caption: 'Summit',
        ),
      ];

      // when
      for (final row in rows) {
        await db.into(db.photos).insert(row);
      }
      final read = await (db.select(
        db.photos,
      )..orderBy([(p) => OrderingTerm.asc(p.id)])).get();

      // then
      expect(read, rows);
      expect(read.first.routeId, isNull);
      expect(read.first.takenAt, isNull);
      expect(read.last.takenAt!.isUtc, isTrue);
    });

    test('deleting a route keeps its photos and clears routeId', () async {
      // given
      final db = createInMemoryDatabase();
      addTearDown(db.close);
      await insertExpedition(db);
      await insertRoute(db);
      await db.into(db.photos).insert(photo('p1'));
      await db.into(db.photos).insert(photo('p2', routeId: 'route-1'));

      // when
      await db.delete(db.routes).go();
      final read = await (db.select(
        db.photos,
      )..orderBy([(p) => OrderingTerm.asc(p.id)])).get();

      // then
      expect(read.map((p) => p.id), ['p1', 'p2']);
      expect(read.map((p) => p.routeId), [null, null]);
      expect(read.map((p) => p.expeditionId), ['expedition-1', 'expedition-1']);
    });

    test('deleting an expedition deletes its routes and photos', () async {
      // given
      final db = createInMemoryDatabase();
      addTearDown(db.close);
      await insertExpedition(db);
      await insertRoute(db);
      await db.into(db.photos).insert(photo('p1'));
      await db.into(db.photos).insert(photo('p2', routeId: 'route-1'));

      // when
      await db.delete(db.expeditions).go();

      // then
      expect(await db.select(db.routes).get(), isEmpty);
      expect(await db.select(db.photos).get(), isEmpty);
    });

    test('rejects a photo for a missing expedition', () async {
      // given
      final db = createInMemoryDatabase();
      addTearDown(db.close);

      // when
      final insert = db
          .into(db.photos)
          .insert(photo('p1', expeditionId: 'no-such-expedition'));

      // then
      await expectLater(insert, throwsA(isA<Exception>()));
      expect(await db.select(db.photos).get(), isEmpty);
    });

    test('rejects a photo whose route does not exist', () async {
      // given
      final db = createInMemoryDatabase();
      addTearDown(db.close);
      await insertExpedition(db);

      // when
      final insert = db
          .into(db.photos)
          .insert(photo('p1', routeId: 'no-such-route'));

      // then
      await expectLater(insert, throwsA(isA<Exception>()));
      expect(await db.select(db.photos).get(), isEmpty);
    });

    test('creates indexes on expeditionId and routeId', () async {
      // given
      final db = createInMemoryDatabase();
      addTearDown(db.close);

      // when
      final rows = await db
          .customSelect("SELECT name FROM pragma_index_list('photos')")
          .get();

      // then
      expect(
        rows.map((r) => r.read<String>('name')),
        containsAll(['photos_expedition_id', 'photos_route_id']),
      );
    });
  });
}
