import 'package:drift/drift.dart';
import 'package:na_vrh/src/data/database/tables/expeditions.dart';
import 'package:na_vrh/src/data/database/tables/routes.dart';

/// A photo attached to an expedition, and optionally to one of its routes.
///
/// The row class is `PhotoRow`, following the `Row` suffix convention.
///
/// The database does not enforce that a photo's route belongs to the photo's
/// expedition, nor clear `coverPhotoId` references when a photo goes away.
/// Those rules are left to the features that use this table.
@DataClassName('PhotoRow')
@TableIndex(name: 'photos_expedition_id', columns: {#expeditionId})
@TableIndex(name: 'photos_route_id', columns: {#routeId})
class Photos extends Table {
  /// Client-generated UUID, supplied by the caller.
  TextColumn get id => text()();

  /// Deleting the expedition deletes its photos.
  TextColumn get expeditionId =>
      text().references(Expeditions, #id, onDelete: KeyAction.cascade)();

  /// Null means an expedition-level photo. Deleting the route keeps the photo
  /// and clears this column, so the photo moves up to the expedition.
  TextColumn get routeId =>
      text().nullable().references(Routes, #id, onDelete: KeyAction.setNull)();

  /// Path relative to the app's photo folder, not an absolute path, so it
  /// survives a restore or a changed storage location.
  TextColumn get filePath => text()();

  /// Stored as UTC ISO-8601 text (see `build.yaml`).
  DateTimeColumn get takenAt => dateTime().nullable()();

  /// Unused in v1.
  TextColumn get caption => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
