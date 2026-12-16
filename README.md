# na_vrh

A mobile app for logging mountain summits. The user plans a climb, and on the summit taps a button. The app reads GPS and checks whether they reached the peak they planned. It works fully offline.

This repository is a monorepo.

## Repository layout

```
na_vrh/
├── app/              # Flutter app (see app/README.md)
├── tools/            # Dart tooling, e.g. the peak data pipeline (planned)
├── project/          # Product spec, epics, tickets, todo, design mockups
├── .fvmrc            # Flutter version pin for every Dart/Flutter package here
├── CLAUDE.md         # Development workflow and conventions
└── README.md         # This file
```

Project documents:

- [project/SPEC.md](project/SPEC.md): product spec and decisions
- [project/epics.md](project/epics.md): epic list
- [project/tickets/](project/tickets/): one file per ticket
- [project/todo.md](project/todo.md): unscheduled todos

The development workflow (atomic units, one feature branch per ticket) is described in [CLAUDE.md](CLAUDE.md).

## Flutter version (FVM)

The Flutter version is managed with [FVM](https://fvm.app/install) and pinned once, in [.fvmrc](.fvmrc) at the repository root. Every Dart and Flutter package in the repo (`app/`, and future ones such as `tools/` or a server) uses that same version. FVM finds the pin from any folder inside the repo.

### Setup

1. Install [FVM](https://fvm.app/install).
2. From anywhere in the repo, install the pinned version:

   ```bash
   fvm install
   ```

3. Always use `fvm flutter ...` and `fvm dart ...` instead of plain `flutter` and `dart`, so the pinned version is used.

IDEs: `fvm use` and `fvm install` keep `.vscode/settings.json` pointing VS Code at the pinned SDK (`dart.flutterSdkPath`). In other IDEs, point the Flutter SDK path at `.fvm/versions/<version>` in the repo root.

### Updating the Flutter version

Run from the repository root:

```bash
fvm install <version>      # optional: download it first
fvm use <version> --force
```

`--force` is required because the repo root is not a Flutter project (it has no `pubspec.yaml`), and `fvm use` otherwise refuses or waits for a prompt.

Then:

1. Commit the changed `.fvmrc`, and `.vscode/settings.json` if it changed.
2. In each package, run `fvm flutter pub get`, then its tests and `fvm flutter analyze`.

## Common commands

A [Makefile](Makefile) at the repository root wraps the common commands. Run them from the repo root. Plain `make` lists every target.

| Target | Runs |
|---|---|
| `make help` (the default) | Prints every target with a one-line description |
| `make setup` | `make hooks`, then `fvm install`, then `fvm flutter pub get` in `app/` (so it also enables the git hooks) |
| `make hooks` | `git config core.hooksPath .githooks`: enables the committed git hooks (see [Git hooks](#git-hooks)) |
| `make app-run` | `fvm flutter run` |
| `make app-test` | `fvm flutter test` |
| `make app-analyze` | `fvm flutter analyze` |
| `make app-format` | `fvm dart format .` (rewrites files) |
| `make app-format-check` | `fvm dart format --output=none --set-exit-if-changed .` (read-only, names the files that need formatting) |
| `make app-codegen` | `fvm dart run build_runner build` |
| `make app-codegen-watch` | `fvm dart run build_runner watch` |
| `make app-migrations` | `fvm dart run drift_dev make-migrations`: records the schema and generates the migration helpers after a schema change (see [Changing the database schema](app/README.md#changing-the-database-schema)) |
| `make app-migration-test` | `fvm flutter test test/drift/app_database/migration_test.dart`: the generated migration test. It exists from schema version 2, and before that the target prints a message and fails |
| `make app-build-apk` | `fvm flutter build apk --debug` (needs a JDK) |
| `make app-clean` | `fvm flutter clean`; also deletes `.dart_tool`, so run `make setup` afterwards |
| `make check` | `app-format-check`, `app-analyze` and `app-test`, stopping at the first failure. This is the command CI runs |

App targets start with `app-`, so other packages can add their own prefix later.

Options:

- **Device:** `make app-run on=dev` runs on the dev phone, `make app-run on=sim` on the emulator, and `make app-run DEVICE=<id>` on any device (`DEVICE` wins over `on`). Without any of them, Flutter picks the device.
- **Build mode:** `make app-build-apk build=<debug|profile|release>`, default `debug`. Release builds are not set up for signing yet, so use them for local testing only.

All commands run through `fvm`, so they use the pinned Flutter version. The Makefile needs `make` and FVM installed (see [Flutter version (FVM)](#flutter-version-fvm)).

## Git hooks

The repo has one hook, `pre-push`, in [.githooks/pre-push](.githooks/pre-push). Before a push it runs `make app-test`. If a test fails, the push is blocked and nothing is sent to the remote. It is a local safety net. It can be skipped, so it does not replace CI.

- **What it skips:** a push that only deletes remote branches (for example `git push origin --delete my-feature`) does not run the tests.
- **Missing tools:** if `make` or `fvm` is not on the `PATH`, the push is blocked with a message naming the missing tool, instead of silently skipping the tests.
- **Installing:** git only uses the hooks after `core.hooksPath` is set, and that setting is per clone. Run `make setup` (or just `make hooks`) once in each fresh clone.
- **Skipping:** `git push --no-verify` pushes without running the hook.
- **Working tree:** the tests run against your working tree, not against the commits being pushed, so uncommitted changes can affect the result.
- **First run:** the first test run needs network access, because Drift's SQLite binary is downloaded then.
- **IDEs:** the hook runs in the environment that starts the push. A terminal has your shell's `PATH`, but a push from an IDE's source control panel may not include FVM's folder, and the hook then blocks with "'fvm' was not found". Push from a terminal, or add FVM's folder to the `PATH` in a file your login session reads, not only in `~/.zshrc`.

## Getting started

To run the app, see [app/README.md](app/README.md).
