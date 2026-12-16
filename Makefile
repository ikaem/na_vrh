# Example commands (run from the repo root):
#   make                              # list all targets
#   make setup                        # install FVM Flutter SDK + pub get + enable git hooks
#   make hooks                        # enable the git hooks (tests run before each push)
#   make app-run                      # run on the default device
#   make app-run on=dev               # run on the dev phone (ZT322S9DDL)
#   make app-run on=sim               # run on the emulator (emulator-5554)
#   make app-run DEVICE=<id>          # run on any other device
#   make app-build-apk                # build a debug APK
#   make app-build-apk build=release  # build a release APK (also debug, profile)
#   make app-test                     # run tests
#   make app-format-check             # check formatting, changes nothing
#   make app-migrations               # record the schema after a schema change
#   make app-migration-test           # run the generated migration test
#   make check                        # format check + analyze + test (what CI runs)


.DEFAULT_GOAL := help

.PHONY: help setup hooks app-run app-test app-analyze app-format app-format-check \
	app-codegen app-codegen-watch app-migrations app-migration-test \
	app-build-apk app-clean check

help: ## Show this list of targets
	@grep -hE '^[a-zA-Z_-]+:.*## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*## "} {printf "  %-20s %s\n", $$1, $$2}'

hooks: ## Use the committed git hooks in .githooks (the tests run before each push)
	git config core.hooksPath .githooks

setup: hooks ## Install the pinned Flutter SDK, fetch app dependencies and enable the git hooks
	fvm install
	cd app && fvm flutter pub get


# on=dev or on=sim picks a device for app-run. An explicit DEVICE=<id> takes priority.
DEV_DEVICE := ZT322S9DDL
SIM_DEVICE := emulator-5554
ifneq ($(on),)
  ifeq ($(on),dev)
    DEVICE ?= $(DEV_DEVICE)
  else ifeq ($(on),sim)
    DEVICE ?= $(SIM_DEVICE)
  else
    $(error on=$(on) is not valid, use on=dev or on=sim)
  endif
endif

app-run: ## Run the app (on=dev, on=sim or DEVICE=<id>)
	cd app && fvm flutter run $(if $(DEVICE),-d $(DEVICE))

app-test: ## Run the app tests
	cd app && fvm flutter test

app-analyze: ## Run the Dart analyzer on the app
	cd app && fvm flutter analyze

app-format: ## Format the app code (rewrites files)
	cd app && fvm dart format .

app-format-check: ## Check formatting without changing files
	cd app && fvm dart format --output=none --set-exit-if-changed .

app-codegen: ## Run code generation once
	cd app && fvm dart run build_runner build

app-codegen-watch: ## Run code generation on every change
	cd app && fvm dart run build_runner watch

app-migrations: ## Record the schema and generate migration helpers (after a schema change)
	cd app && fvm dart run drift_dev make-migrations

MIGRATION_TEST := test/drift/app_database/migration_test.dart
app-migration-test: ## Run the generated migration test (exists from schema version 2)
	@test -f app/$(MIGRATION_TEST) || { echo "No migration test yet: it is generated once the schema reaches version 2 (see make app-migrations)."; exit 1; }
	cd app && fvm flutter test $(MIGRATION_TEST)

# build=debug|profile|release picks the app-build-apk mode (default: debug).
build ?= debug
ifeq ($(filter $(build),debug profile release),)
  $(error build=$(build) is not valid, use build=debug, build=profile or build=release)
endif
app-build-apk: ## Build an APK (build=debug|profile|release, default debug)
	cd app && fvm flutter build apk --$(build)

app-clean: ## Delete build output (run make setup afterwards)
	cd app && fvm flutter clean

check: app-format-check app-analyze app-test ## Run the checks CI runs: format, analyze, test
