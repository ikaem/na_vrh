import 'package:drift/drift.dart' show OrderingTerm;
import 'package:flutter_test/flutter_test.dart';
import 'package:na_vrh/src/data/database/app_database.dart';

import '../../../../helpers/database_fixtures.dart';
import '../../../../helpers/in_memory_database.dart';

ReadingRow reading(
  String id, {
  String routeId = 'route-1',
  String attemptId = 'attempt-1',
  DateTime? gpsTimestamp,
}) => ReadingRow(
  id: id,
  routeId: routeId,
  attemptId: attemptId,
  lat: 44.3,
  lon: 15.5,
  accuracyM: 6.5,
  gpsTimestamp: gpsTimestamp ?? DateTime.utc(2026, 1, 3, 10, 15, 30),
);

void main() {
  group('Readings table', () {
    test('round-trips readings across two attempts', () async {
      // given
      final db = createInMemoryDatabase();
      addTearDown(db.close);
      await insertExpedition(db);
      await insertRoute(db);
      final rows = [
        reading('r1', gpsTimestamp: DateTime.utc(2026, 1, 3, 10, 15, 30, 678)),
        reading('r2', gpsTimestamp: DateTime.utc(2026, 1, 3, 10, 15, 31)),
        reading(
          'r3',
          attemptId: 'attempt-2',
          gpsTimestamp: DateTime.utc(2026, 1, 4, 9),
        ),
      ];

      // when
      for (final row in rows) {
        await db.into(db.readings).insert(row);
      }
      final read = await (db.select(
        db.readings,
      )..orderBy([(r) => OrderingTerm.asc(r.id)])).get();

      // then
      expect(read, rows);
      expect(read.map((r) => r.attemptId), [
        'attempt-1',
        'attempt-1',
        'attempt-2',
      ]);
      expect(read.first.gpsTimestamp.isUtc, isTrue);
      expect(read.first.gpsTimestamp.millisecond, 678);
    });

    test('deleting a route deletes its readings', () async {
      // given
      final db = createInMemoryDatabase();
      addTearDown(db.close);
      await insertExpedition(db);
      await insertRoute(db, id: 'route-1');
      await insertRoute(db, id: 'route-2');
      await db.into(db.readings).insert(reading('r1', routeId: 'route-1'));
      await db.into(db.readings).insert(reading('r2', routeId: 'route-2'));

      // when
      await (db.delete(db.routes)..where((r) => r.id.equals('route-1'))).go();
      final remaining = await db.select(db.readings).get();

      // then
      expect(remaining.map((r) => r.id), ['r2']);
    });

    test('deleting an expedition deletes readings through the route', () async {
      // given
      final db = createInMemoryDatabase();
      addTearDown(db.close);
      await insertExpedition(db);
      await insertRoute(db);
      await db.into(db.readings).insert(reading('r1'));

      // when
      await db.delete(db.expeditions).go();

      // then
      expect(await db.select(db.routes).get(), isEmpty);
      expect(await db.select(db.readings).get(), isEmpty);
    });

    test('rejects a reading for a missing route', () async {
      // given
      final db = createInMemoryDatabase();
      addTearDown(db.close);

      // when
      final insert = db
          .into(db.readings)
          .insert(reading('r1', routeId: 'no-such-route'));

      // then
      await expectLater(insert, throwsA(isA<Exception>()));
      expect(await db.select(db.readings).get(), isEmpty);
    });

    test('creates an index on routeId', () async {
      // given
      final db = createInMemoryDatabase();
      addTearDown(db.close);

      // when
      final rows = await db
          .customSelect("SELECT name FROM pragma_index_list('readings')")
          .get();

      // then
      expect(
        rows.map((r) => r.read<String>('name')),
        contains('readings_route_id'),
      );
    });
  });
}
