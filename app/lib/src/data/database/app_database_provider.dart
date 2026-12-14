import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:na_vrh/src/data/database/app_database.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_database_provider.g.dart';

/// The on-device executor (`<documents folder>/na_vrh.sqlite`).
///
/// Kept separate from [appDatabase] so tests override only this platform
/// dependent part with an in-memory executor.
@Riverpod(keepAlive: true)
QueryExecutor appDatabaseExecutor(Ref ref) => driftDatabase(name: 'na_vrh');

/// The app's database, closed when the provider is disposed.
@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) {
  final db = AppDatabase(ref.watch(appDatabaseExecutorProvider));
  ref.onDispose(db.close);
  return db;
}
