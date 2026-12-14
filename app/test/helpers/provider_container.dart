import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// `Override` is not exported from flutter_riverpod.dart in Riverpod 3.
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:na_vrh/src/data/database/app_database_provider.dart';

/// Creates a [ProviderContainer] for a test and disposes it when the test ends.
ProviderContainer createContainer({List<Override> overrides = const []}) {
  final container = ProviderContainer(overrides: overrides);
  addTearDown(container.dispose);
  return container;
}

/// Replaces the on-device executor with an in-memory one.
///
/// The real executor needs a platform channel, which unit tests cannot use.
Override inMemoryExecutorOverride() =>
    appDatabaseExecutorProvider.overrideWithValue(NativeDatabase.memory());
