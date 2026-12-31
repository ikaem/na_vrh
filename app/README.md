# na_vrh app

Flutter app for logging mountain summits. Android is the target for now. The `ios/` folder is generated so it is ready later, but iOS is not built or tested yet.

The Flutter version is pinned for the whole repository. Install FVM and the pinned version first, as described in the [root README](../README.md#flutter-version-fvm), and use `fvm flutter ...` for every command below.

## Requirements

- Android Studio or the Android SDK command-line tools, and an Android device or emulator.
- A JDK, version 17 or newer. Android Studio includes one. If you only use the command-line tools, install a JDK separately and make sure `JAVA_HOME` is set.

## Setup

From the `app/` folder:

```bash
fvm flutter pub get    # installs the Dart dependencies
```

## Run

Start an emulator or connect a device, then:

```bash
fvm flutter run
```

In VS Code, use the `na_vrh (debug)` launch configuration instead.

From the repo root, the same thing is `make app-run` (`make app-run on=dev` or `on=sim` picks a device, see the [root README](../README.md#common-commands)).

## Test and check

```bash
fvm flutter test       # run all tests
fvm flutter analyze    # static analysis
fvm dart format .      # format the code
```

From the repo root, the equivalents are `make app-test`, `make app-analyze` and `make app-format`. `make check` runs the format check, analyzer and tests together, as CI does (see the [root README](../README.md#common-commands)).

## Code generation

Riverpod providers are written with the `@riverpod` annotation, and `build_runner` generates the matching `*.g.dart` files. Drift uses the same tool for the database code.

```bash
fvm dart run build_runner build    # generate once (the first run takes about 30 seconds)
fvm dart run build_runner watch    # regenerate on every change while developing
```

- Generated files are committed, in the same commit as the annotated file that produces them. A fresh clone runs and tests without a codegen step.
- After changing annotated code, regenerate and commit the result together with it. A stale generated file is easy to miss, so always regenerate before committing.
- Generated files are excluded from analysis (see `analysis_options.yaml`).

## Dates

Dates are stored as UTC and read back as UTC.

- `app/build.yaml` sets Drift's `store_date_time_values_as_text: true`, so every `DateTime` column is stored as ISO-8601 UTC text, for example `2026-01-02T03:04:05.678009Z`. The same instant comes back as a UTC `DateTime`, with milliseconds and microseconds intact.
- Drift's default is integer seconds, which drops the sub-second part and reads back as local time. That would break the spec's "always UTC" rule, so do not remove the option.
- Pass UTC values when writing (`DateTime.now().toUtc()`). Convert to local time only at the display edge.
- SQL compares dates as text. UTC ISO strings sort correctly, so ordering and range queries work as expected.

## Changing the database schema

The schema is versioned. `drift_schemas/app_database/drift_schema_v1.json` is a snapshot of version 1, the initial schema with all four tables. Drift's migration tooling (configured in `app/build.yaml`) uses these snapshots to generate upgrade helpers and tests.

After the first release, every schema change follows these steps:

1. Change the table definitions.
2. Increase `schemaVersion` in `AppDatabase`.
3. Run `fvm dart run drift_dev make-migrations` (from the repo root: `make app-migrations`). It writes the new schema dump (`drift_schema_vN.json`), generates `app_database.steps.dart` (a step-by-step upgrade helper), generates test helpers under `test/drift/app_database/generated/` and a `migration_test.dart`, and prints an `onUpgrade: stepByStep(from1To2: ...)` snippet. It does not regenerate the table code in `app_database.g.dart`.
4. Add the snippet to `AppDatabase.migration`, next to the existing `beforeOpen` step, and write the step (for example `await m.addColumn(schema.expeditions, schema.expeditions.archivedAt);`). Import the generated helper with a package import (`package:na_vrh/src/data/database/app_database.steps.dart`), placed so `directives_ordering` is happy (it sorts before the `tables/` imports).
5. Run `fvm dart run build_runner build` (`make app-codegen`), which regenerates `app_database.g.dart` for the changed tables.
6. Run the generated migration test: `fvm flutter test test/drift/app_database/migration_test.dart` (`make app-migration-test`, which says so if the test does not exist yet). It checks every upgrade path from each recorded version to each later one.
7. Commit all of it, generated files included.

Safety net: if a table changes but `schemaVersion` does not, `make-migrations` stops with an error instead of overwriting the existing snapshot.

Before the first release, there is a shorter path: delete `drift_schema_v1.json` and run the command again (`make app-migrations`), without changing the version. There are no installed users yet whose data must survive.

`test/drift/**` is excluded from analysis (see `analysis_options.yaml`), because the generated `migration_test.dart` triggers a `directives_ordering` info. The generated test still runs under `flutter test`.

## State management

State is managed with [Riverpod](https://riverpod.dev), using code generation.

- **Writing providers:** use the `@riverpod` annotation.
  - A function for a simple or read-only provider. A class (a notifier) when there is state with methods.
  - Parameters are plain function arguments, and generate a family provider (`xyzProvider(arg)`).
  - Annotated functions take a plain `Ref ref`.
  - Each file with annotated providers has a `part 'name.g.dart';` line.
  - Providers are disposed when nothing listens to them. Use `@Riverpod(keepAlive: true)` for anything that must live for the whole app, such as the database or the router.
  - Do not use the legacy provider types. The package keeps them behind a separate `legacy.dart` import, so do not import that.
- **Where providers live:**
  - Repository and service providers go in the feature's `data/`. The database provider goes in `data/database/`.
  - UI state providers go in `presentation/`.
  - `domain/` never imports Riverpod. It stays plain Dart.
- **The root:** `main.dart` runs the app inside a `ProviderScope`.
- **Tests:** override providers with `ProviderScope(overrides: [...])` in widget tests, and `ProviderContainer(overrides: [...])` in unit tests.
- **Worked example, the database provider** (`lib/src/data/database/app_database_provider.dart`):
  - Two keep-alive providers. `appDatabaseExecutor` returns the on-device executor (`driftDatabase(name: 'na_vrh')`, file `na_vrh.sqlite` in the documents folder), declared as returning `QueryExecutor`. `appDatabase` builds `AppDatabase` from it and closes it on disposal (`ref.onDispose(db.close)`).
  - The executor is its own provider because it needs a platform channel, which unit tests cannot use. Tests override only that one, so the real `AppDatabase` wiring still runs.
  - In tests, use `createContainer(overrides: [inMemoryExecutorOverride()])` from `test/helpers/provider_container.dart`. It disposes the container after the test. Table tests that do not need Riverpod keep using `createInMemoryDatabase()`.
  - Import `Override` from `package:flutter_riverpod/misc.dart` (`show Override`). Riverpod 3 does not export it from `flutter_riverpod.dart`.
- **Second example, the router** (`lib/src/app_router.dart`): `appRouter` is also `@Riverpod(keepAlive: true)`, because a router must live as long as the app. A disposed router would lose the navigation stack. It returns `createAppRouter()`, and tests start the app at another location with `pumpApp(tester, initialLocation: ...)` from `test/helpers/pump_app.dart`.

## Navigation

Navigation uses [go_router](https://pub.dev/packages/go_router). Features navigate with the plain path strings in `lib/src/core/routing/route_paths.dart`, never by building a path by hand, and never by importing the router.

To add a route:

1. Add a path constant to `RoutePaths`. If the path has a parameter, also add a builder that encodes it (like `RoutePaths.expedition(id)`), and write its test first in `test/src/core/routing/route_paths_test.dart`.
2. Add a `GoRoute` for it in `createAppRouter` (`lib/src/app_router.dart`), using the constant as its `path`.
3. Pass IDs in the path, not whole objects. The screen reads the id from `state.pathParameters`, which is already decoded, and loads its data from the database.

## Design system

The design tokens live in `lib/src/core/theme/` and mirror [`project/design/shared/tokens.css`](../project/design/shared/tokens.css). If the approved look changes, change both.

| File | Holds |
|---|---|
| `app_palette.dart` | the colors, as a `ThemeExtension` |
| `app_dimensions.dart` | spacing, corner radii and sizes |
| `app_theme.dart` | `AppTheme.light`: the color scheme and type scale |

**Widgets never hard-code a color or a size.**

- Colors come from the `ColorScheme` where there is a standard slot (`Theme.of(context).colorScheme.primary` for the accent), and from `context.palette` for the rest (`warm`, `panel`, `accentSoft`). Do not mix the two for the same color in one widget.
- Sizes come from `AppSpacing`, `AppRadius` and `AppSizes`.
- Text styles come from `Theme.of(context).textTheme`.

**Contrast is tested.** The app is used outdoors, so text must reach 4.5 to 1 against its background (3 to 1 for the focus ring). `test/src/core/theme/app_palette_test.dart` checks each pair the design uses, and that its ratio has not moved by more than 0.02. When a test fails, change the color, not the test. If the approved look itself changes, update `tokens.css`, the palette and the recorded ratios together. If a widget puts text on a new pair of colors, add that pair to the test.

**Dark theme:** not chosen. Adding one later means a second `AppPalette` and a second `ThemeData`, with no widget changes, which is why the palette is a `ThemeExtension`.

## Shared widgets

The shared widgets live in `lib/src/core/widgets/`. A feature uses them instead of styling Material buttons itself. The list will grow with the other tickets of epic 16.

- **`AppButton.primary`:** the one main action of a screen. Never two on a screen.
- **`AppButton.secondary`:** the other action next to the primary one. Use `large: true` when it must be as easy to hit as the primary, such as Cancel in a confirmation.
- **`AppButton.compact`:** an action inside a list row (`narrow: true` leaves more room for the row text).
- **`AppButton.text`:** a link-like action, with a trailing chevron.
- **`AppButton.quiet`:** a low-key action, such as End expedition, or Cancel while waiting.
- **`AppIconButton`:** a round button with only an icon, such as Back or More actions. Its `tooltip` is what a screen reader reads.

Primary and secondary fill the width, so put them in a column or a footer. In a `Row`, wrap them in `Expanded`, or the layout throws.

## Project structure and conventions

```
app/
├── lib/
│   ├── main.dart                 # entry point only
│   └── src/
│       ├── app.dart              # NaVrhApp: root widget, theme
│       ├── home_screen.dart      # placeholder screen
│       ├── app_router.dart       # route table and router provider
│       ├── not_found_screen.dart # router error page
│       ├── core/                 # shared helpers with no feature knowledge
│       │   ├── routing/          # route path constants and builders
│       │   ├── theme/            # palette, dimensions and ThemeData
│       │   └── widgets/          # shared widgets, such as the buttons
│       ├── data/
│       │   └── database/         # Drift database, tables, migrations
│       └── features/
│           └── <feature>/
│               ├── data/         # repositories, database access, their Riverpod providers
│               ├── domain/       # plain Dart models and pure logic (unit-tested)
│               └── presentation/ # screens, widgets, UI state providers
└── test/
    ├── helpers/                  # shared test helpers, not mirrored from lib
    └── src/                      # mirrors lib/src/
```

Folders are created by the first ticket that needs them.

- **The app layer:** `main.dart` and the files at the top of `lib/src/` (`app.dart`, `home_screen.dart`, `app_router.dart`, `not_found_screen.dart`). It composes features and may import them. Features and `core/` never import it.
- **Home is not a feature.** The current home screen is a placeholder. Its real content will come from other features, so it lives in the app layer. When the designs are decided, it either becomes one feature's screen or stays an app-level shell.
- **Layers inside a feature:**
  - `data/`: repositories, database access, and the Riverpod providers that expose them.
  - `domain/`: plain Dart models and pure logic (no Flutter, Drift or Riverpod imports), so it can be unit-tested directly.
  - `presentation/`: screens, widgets, and UI state providers.
- **Boundaries:** a feature may use `core/` and `data/database/`. It does not import another feature's `presentation/`. Shared logic between features moves down into `core/`. `data/database/` may import a feature's pure-Dart `domain/` enums (for example the route enums used by the `Routes` table), and `domain/` never imports from the data layer.
- **Imports:** package imports (`package:na_vrh/src/...`), not relative paths, across folders.
- **Why `src/`:** it keeps `lib/` to a single entry file and matches the Dart package layout. Nothing outside the app imports it, so it is a layout choice, not a privacy boundary.
- **Tests:** a test mirrors its source path. `lib/src/x.dart` is tested by `test/src/x_test.dart`. Shared helpers (provider overrides, in-memory database, router pumping) live in `test/helpers/`. `main.dart` has no test, since it only calls `runApp`.
- **Files:** snake_case names, one main public class per file. Small related enums may share a file (for example `route_enums.dart`).

## Package ID

`xyz.imkaem.navrh` on both Android and iOS.
