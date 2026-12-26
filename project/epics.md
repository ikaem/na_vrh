# na_vrh - Epics

Derived from [SPEC.md](./SPEC.md). Section numbers refer to that file. Tickets live in `project/tickets/`: epic 1 is done, epic 2 (design, in `project/tickets/epic_2/`) is in progress, and tickets for the other epics are not written yet.

Epic numbers changed when Design was added as epic 2: the epics that were numbered 2 to 14 are now 3 to 15.

## Epics

1. **Project foundations** (sec 10, 14)
   Flutter project, folder structure, navigation setup, a Makefile for common commands (run, test, build), Riverpod and Drift setup, linting, a basic CI job that runs tests, and schema v1 with the migration setup.

2. **Design** (design/screens.md)
   The screens of the app, drawn as HTML mockups before the epics that build them. It starts with the shared style and components, then one ticket per screen, built and reviewed one piece at a time (the process is in `project/design/screens.md`). Done: 2.1 Home. Next: 2.2 New expedition. The other screens are listed in `screens.md` and are planned after those two.
   Depends on: nothing. The epics that build screens use the approved mockups.

3. **Peak data pipeline** (sec 4, 14)
   The Dart script that queries Overpass and writes the deterministic peaks file, plus the spot check of known peaks.

4. **Peak data in app and picker** (sec 4, 5)
   Load the bundled asset, a peak repository, diacritic-insensitive search, sorting by distance, and the picker UI.
   Depends on: 1, 3.

5. **Expeditions and routes** (sec 2, 3, 8, 11)
   Planning a peak (creates an expedition and a route), adding a peak to an expedition, rename, move a route, delete rules, the "hide trivial expedition" UI rule, derived status, and manual entries.
   Depends on: 1, 4.

6. **Settings** (sec 6.1, 6.5)
   A settings screen and storage for the tolerance and the accuracy threshold, with sensible defaults.
   Depends on: 1.

7. **Location and detection** (sec 6)
   Permissions, the GPS service, waiting for a good fix, reading collection, haversine, averaging, matching against the tolerance, storing readings and attempts, and the result screen. Triangulation is built as a second, swappable method.
   Depends on: 1, 5, 6.

8. **Timed routes** (sec 6A)
   Start with a GPS fix, saving `started_at` immediately, duration on completion, the "awaiting summit" state, and editing the start time.
   Depends on: 7.

9. **History screen** (sec 7)
   The flat list, the per-peak view, expedition grouping, sort and filter, edit and delete, and the empty state.
   Depends on: 5, and on 7 for real data.

10. **Photos** (sec 9)
    Camera and picker, resize and copy into app storage, attach to an expedition or a route, cover photos, a gallery UI, and file cleanup on delete.
    Depends on: 5.

11. **Export and import** (sec 12)
    The zip with JSON and photos, share sheet, and restore.
    Depends on: 5, 10. Blocked on the open export questions in SPEC.md section 15.

12. **Data refresh automation** (sec 14)
    The monthly CI job, deterministic output checks, the sanity check, and the PR summary.
    Depends on: 3.

13. **Field testing and tuning** (sec 6, 15)
    Recording real hikes to compare averaging vs triangulation, and settling the default tolerance and accuracy threshold.
    Depends on: 6, 7.

14. **Play Store release** (sec 14)
    App name, icon and listing, release signing, a privacy policy and data safety form (the app uses location and photos), and distribution through an internal test track.
    Depends on: a usable app.
    Note (to verify): Google Play may require newly created personal developer accounts to run a closed test with a minimum number of testers for a minimum period before production access. If it applies, start the closed test early, since it is a calendar wait, not work.

15. **Release automation**
    Scope not defined yet. Placeholder epic, to be defined once the manual release process (epic 14) is understood.
    Depends on: 14.

## Suggested order

Design (2) is done screen by screen, ahead of the epics that build those screens.

First usable version: 1, 3, 4, 5, 6, 7, then a minimal 9. That reaches "plan a peak, detect it, see it in a list".

Then 8, 10, 11, 12, 13 and 14 in any order, with 15 last.
