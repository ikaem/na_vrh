# na_vrh - Epics

Derived from [SPEC.md](./SPEC.md). Section numbers refer to that file. Tickets live in `project/tickets/`: epic 1 is done, epic 2 (design, in `project/tickets/epic_2/`) is done for the screens a working app needs, and tickets for the other epics are not written yet.

Epic numbers changed when Design was added as epic 2: the epics that were numbered 2 to 14 are now 3 to 15. Epic 16 was added later and is numbered last to avoid renumbering again. The "Suggested order" says when to do it.

## Epics

1. **Project foundations** (sec 10, 14)
   Flutter project, folder structure, navigation setup, a Makefile for common commands (run, test, build), Riverpod and Drift setup, linting, a basic CI job that runs tests, and schema v1 with the migration setup.

2. **Design** (design/screens.md)
   The screens of the app, drawn as HTML mockups before the epics that build them. It starts with the shared style and components, then one ticket per screen, built and reviewed one piece at a time (the process is in `project/design/screens.md`). Tickets, all done: 2.1 Home, 2.2 New expedition, 2.3 Detect flow, 2.4 Expedition screen, 2.5 All expeditions and the Start sheet, 2.6 History, Home v5 and a small fix to All expeditions. That covers the screens a working app needs. The rest (Settings, Add a past climb, edit forms, the not reached reminder and Not reached screen, export, photos, error states, icon and splash) are in the todo and are planned later.
   Depends on: nothing. The epics that build screens use the approved mockups.

3. **Peak data pipeline** (sec 4, 14)
   The Dart script that queries Overpass and writes the deterministic peaks file, plus the spot check of known peaks.

4. **Peak data in app and picker** (sec 4, 5)
   Load the bundled asset, a peak repository, diacritic-insensitive search, and the picker UI in its two forms: multi-select (New expedition) and single-select (Add peak). The list is sorted by distance when the location is known and alphabetically otherwise. The picker never asks for location permission: it uses the last known location only if permission is already granted. It starts alphabetical, and distance sorting is added once the location service from epic 7 exists.
   Depends on: 1, 3, 16.

5. **Expeditions and routes** (sec 2, 3, 8, 11)
   Starts with the **version 2 migration** (`planned_date`, `closed_at`, `reminder_dismissed_at`). Then planning an expedition (the default name rule, creating the expedition and its routes), adding a peak, rename, change the planned date, delete rules, the "hide trivial expedition" UI rule, derived status, and Mark as reached (manual). Screens built here, from the approved mockups: New expedition, All expeditions, the Expedition screen, and Home's normal mode. Moving a route between expeditions and manual entries ("Add a past climb") are not in the first version.
   Depends on: 1, 4, 16.

6. **Settings** (sec 6.1, 6.5)
   A settings screen and storage for the tolerance and the accuracy threshold, with sensible defaults. Not needed for the first usable version: until then, tolerance and accuracy are constants. The Settings screen is not designed yet.
   Depends on: 1, and on a Settings design.

7. **Location and detection** (sec 6)
   Permissions, the GPS service, waiting for a good fix (with a timeout), keeping the screen awake, reading collection, haversine, averaging, matching against the nearest unreached peak within the tolerance, storing readings and attempts (cancelling discards everything), and the Detect screen with its states, including the user's confirmation of the found peak and completing the route only after it. Triangulation is built as a second, swappable method.
   Depends on: 1, 5, 8 (part A), 16.

8. **Start and timed routes** (sec 6A)
   Two parts.
   - **Part A, basic Start:** the Start confirmation sheet (plain and with the "ends the current expedition" warning), the started state for all routes at once with `started_at` saved immediately, one expedition in progress at a time, the three ways an expedition ends (all routes reached, another one started, the End expedition action with its confirmation), Home's focus mode, and "On the way" for unreached peaks. Start never blocks on location. Part A is part of the first usable version.
   - **Part B, timing:** the start fix, duration on completion (and its display), and editing the start time.
   Depends on: part A on 1, 5, 16; part B on 7.

9. **History screen** (sec 7)
   **First slice** (as designed): a list of ended expeditions, newest first, with month headers, a Manual label and the empty state, plus the History entry in Home's top bar. **Later:** the per-ascent flat list, the per-peak view, expedition grouping, sort and filter, edit and delete.
   Depends on: 5, 16, and on 7 for real data.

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
    Depends on: 7 (and 6 if the values should be adjustable).

14. **Play Store release** (sec 14)
    App name, icon and listing, release signing, a privacy policy and data safety form (the app uses location and photos), and distribution through an internal test track.
    Depends on: a usable app.
    Note (to verify): Google Play may require newly created personal developer accounts to run a closed test with a minimum number of testers for a minimum period before production access. If it applies, start the closed test early, since it is a calendar wait, not work.

15. **Release automation**
    Scope not defined yet. Placeholder epic, to be defined once the manual release process (epic 14) is understood.
    Depends on: 14.

16. **Design system in Flutter** (design/shared/, design/screens.md)
    The approved look as a Flutter theme and shared widgets, built once so the screen epics reuse them. Tickets (in `project/tickets/epic_16/`, in this order):
    - 16.1 Design tokens and app theme (the palette as a `ThemeExtension`, dimensions, the `TextTheme`, contrast tests).
    - 16.2 Buttons (primary, secondary, compact, text, quiet, and the round icon button).
    - 16.3 Icons (the 29 mockup SVGs through `flutter_svg`, `AppIcon`).
    - 16.4 Cards, tiles and status indicators (card, icon and date tiles, state marker, status chip, progress segments, hint).
    - 16.5 Lists and rows (list row, peak row, add row, month header, list caption and message).
    - 16.6 Form controls (text field, search field, choice chip, pick row).
    - 16.7 Overlays and pickers (action bar, sheet, confirmation dialog, menu, themed date and time pickers).
    - 16.8 Screen structure (screen frame, top bar, labeled top bar entries, status and empty block).
    - 16.9 Progress and time displays (duration text, elapsed time, progress ring, activity indicator, the big New expedition action).
    - 16.10 Widget catalog (a debug-only screen with every widget, and a smoke test at 360 px and a large font size).

    The placeholder Home screen keeps its default look until the screen epics build the real screens. It needs the design tickets 2.1 to 2.6 to be done, so every component is known (they are).
    Depends on: 1, and on 2 for the components it builds.

## Suggested order

Design (2) is done for the screens a working app needs, ahead of the epics that build them. More design tickets (the todo list) come later.

First usable version: 1 (done), 16 (tickets 16.1 to 16.10 in order, the catalog last as a check), 3, 4 (alphabetical first), 5, 8 (part A), 7, then the first slice of 9. That reaches "plan a peak, start, detect it, see it in History".

Then 8 (part B), 6, 10, 11, 12, 13 and 14 in any order, with 15 last. The post-MVP items in the todo (test mode, the not reached reminder, the rest of History, localization) are scheduled after the first usable version.
