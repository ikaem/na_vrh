import 'package:drift/drift.dart';
import 'package:na_vrh/src/data/database/tables/routes.dart';

/// One raw GPS sample taken during a detection attempt.
///
/// Every sample is kept, not just the final position, so the averaging and
/// triangulation methods can be compared and re-run later, including on old
/// climbs. There is no attempts table: an attempt is only the [attemptId]
/// grouping column.
///
/// The row class is `ReadingRow`, following the `Row` suffix convention.
@DataClassName('ReadingRow')
@TableIndex(name: 'readings_route_id', columns: {#routeId})
class Readings extends Table {
  /// Client-generated UUID, supplied by the caller.
  TextColumn get id => text()();

  /// Deleting the route deletes its readings.
  TextColumn get routeId =>
      text().references(Routes, #id, onDelete: KeyAction.cascade)();

  /// Groups the readings from one Detect tap (a UUID). Not unique per route,
  /// since several attempts can exist for one route.
  TextColumn get attemptId => text()();

  RealColumn get lat => real()();

  RealColumn get lon => real()();

  /// The accuracy radius reported by the GPS fix.
  RealColumn get accuracyM => real()();

  /// The time from the GPS fix, not the device clock. Stored as UTC
  /// ISO-8601 text (see `build.yaml`).
  DateTimeColumn get gpsTimestamp => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
