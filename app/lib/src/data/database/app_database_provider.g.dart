// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The on-device executor (`<documents folder>/na_vrh.sqlite`).
///
/// Kept separate from [appDatabase] so tests override only this platform
/// dependent part with an in-memory executor.

@ProviderFor(appDatabaseExecutor)
final appDatabaseExecutorProvider = AppDatabaseExecutorProvider._();

/// The on-device executor (`<documents folder>/na_vrh.sqlite`).
///
/// Kept separate from [appDatabase] so tests override only this platform
/// dependent part with an in-memory executor.

final class AppDatabaseExecutorProvider
    extends $FunctionalProvider<QueryExecutor, QueryExecutor, QueryExecutor>
    with $Provider<QueryExecutor> {
  /// The on-device executor (`<documents folder>/na_vrh.sqlite`).
  ///
  /// Kept separate from [appDatabase] so tests override only this platform
  /// dependent part with an in-memory executor.
  AppDatabaseExecutorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appDatabaseExecutorProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appDatabaseExecutorHash();

  @$internal
  @override
  $ProviderElement<QueryExecutor> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  QueryExecutor create(Ref ref) {
    return appDatabaseExecutor(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(QueryExecutor value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<QueryExecutor>(value),
    );
  }
}

String _$appDatabaseExecutorHash() =>
    r'0adf1c1e1597212db6a8d21b38b5c1d8f3d01851';

/// The app's database, closed when the provider is disposed.

@ProviderFor(appDatabase)
final appDatabaseProvider = AppDatabaseProvider._();

/// The app's database, closed when the provider is disposed.

final class AppDatabaseProvider
    extends $FunctionalProvider<AppDatabase, AppDatabase, AppDatabase>
    with $Provider<AppDatabase> {
  /// The app's database, closed when the provider is disposed.
  AppDatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appDatabaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appDatabaseHash();

  @$internal
  @override
  $ProviderElement<AppDatabase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppDatabase create(Ref ref) {
    return appDatabase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppDatabase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppDatabase>(value),
    );
  }
}

String _$appDatabaseHash() => r'718612f01bde3dbcf73bf12fbda676bbc3bdc33a';
