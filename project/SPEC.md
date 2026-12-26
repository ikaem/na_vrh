# na_vrh - Spec (draft v0.6)

A simple mobile app: the user plans a mountain trip, optionally presses Start at the trailhead, and on the summit taps a button. The app reads GPS and tells them whether they reached that peak. Photos can be attached along the way, and a history screen shows everything they have climbed.

Personal tool first. Rankings or social features are out of scope, but the data model should not block them later.

Screens and interaction decisions are in [design/screens.md](./design/screens.md). Where a decision there changes behavior or data, it is recorded here too.

---

## 1. Goals and non-goals

**Goals**
- Work fully offline (summits often have no signal).
- Answer one question: "Am I at the summit of the peak I planned?"
- Keep a personal log of climbs, with duration and photos, and enough raw data to re-evaluate them later.

**Non-goals (v1)**
- Background or continuous location tracking.
- Accounts, multi-device sync, rankings, leaderboards.
- Map tiles or route tracking.
- Anti-cheat (mock location detection is optional and low priority).
- Peaks outside Croatia.
- Building, testing, or releasing for iOS (the platform folder is generated and ready, see section 14).
- Destinations that are not peaks (free-form points).
- A custom in-app camera screen (the OS camera and photo picker are used).

---

## 2. Terminology

- **Expedition:** a trip. It holds photos and one or more routes, and has an optional planned date.
- **Route:** one target to reach. In v1 a route targets a single peak. It has its own Start, Detect, tolerance, duration and photos.
- **Active expedition:** planned (nothing started yet) or in progress.
- **Ended expedition:** an expedition that is over. It is **completed** (every route reached) or **partly completed** (it ended with at least one route not reached).
- **All expeditions:** a screen listing every active expedition, opened from Home. Ended expeditions are in History (section 7).

Creating an expedition picks one or more peaks and creates a route for each. A ridge traverse is one expedition with several routes.

---

## 3. Core flow

1. **Plan:** from Home, the user chooses **New expedition**. On one screen they pick one or more peaks from the peak list (section 5), optionally set a planned date (a calendar day; the default is no date), and can edit the suggested name (see "Default name" below). Creating it makes an expedition with one route per peak, and returns to Home. Can be done at home.
2. **Add more peaks (optional):** later, the user adds another peak to the same expedition (**Add peak**).
3. **Photos (any time):** photos can be added to the expedition or to one of its routes from the moment it is planned, even before any top is reached (see section 9).
4. **Start (optional):** at the trailhead, the user presses **Start** on the expedition. A confirmation opens first, so it never starts by accident. Once confirmed, it starts all the expedition's routes together, with the same start time and the same GPS fix (see 6A). Start never depends on the planned date. If another expedition is in progress, the same confirmation says that it will end (see 6A). Detect is available only on an expedition in progress, so a user who forgot Start presses Start at the summit and then Detect. The duration is then meaningless, and the start time can be edited afterwards. Start never blocks on location: it asks for the location and takes a fix if it can, but if permission is denied or there is no fix, the expedition starts anyway without a start fix.
5. **Detect:** on the summit, the user taps **Detect** on the expedition. A confirmation opens first. It is also the "getting ready" screen: it tells the user to stand still for about 10 seconds.
6. **Collect:** app waits for a good GPS fix, then collects readings (see 6).
7. **Resolve:** the app computes a position and compares it with the expedition's unreached peaks, using the tolerance (see 6.4).
8. **Result:**
   - A peak is within tolerance: the app shows which one, and the user confirms. Only then is the route marked completed, logged with the date (and duration, if it was started). A small "Not correct" option lets the user choose another peak. That flow is future work.
   - No peak is within tolerance: "You are N m away from <nearest peak>", nothing is completed, and the expedition keeps running.
9. Repeat climbs of the same peak are new expeditions on different dates.

Detection only compares against the unreached peaks of the expedition in progress, a handful of known peaks, so most peak-matching ambiguity (nearby tops, duplicate names, ridge summits) does not arise.

Several routes can be started at the same time, including in v1. Starting an expedition starts all its routes at once (see 6A).

**Expedition UI rule:** the expedition layer is shown only when it has 2 or more routes, or has its own photos or notes. A single-route expedition with nothing extra looks like a plain climb.

**Derived values:** an expedition's dates and status (planned, in progress, completed, partly completed) are computed from its routes, not stored separately. The exception is the planned date, which is the user's own input and is stored on the expedition (section 10).

**Default name:** the name is suggested from the peaks picked, and the user can edit it. One peak: its name. Two peaks: "A and B". Three or more: the first peak tapped, then the count ("A and 2 more"). The date is not part of the name. While the user is picking, the field follows the suggestion until they type in it, and clearing it brings the suggestion back. Peak order does not matter: an expedition's routes show in the order they were added.

**Home** shows what the user acts on, not an archive. It fits on one phone screen without scrolling, and has two modes:
- **Normal mode (nothing in progress):**
  - **Today:** a card for the expedition scheduled for today, with one big Start button.
  - **New expedition:** a big round button in the middle of the screen.
  - **Coming up:** the other planned expeditions, soonest first, then the unscheduled ones, then the trips whose date has passed, as compact rows (name, date, Start). A trip whose date has passed stays here, at the end of the list, marked "Planned <date>" and with a small "Past date" label. Nothing is hidden or deleted automatically, and every row keeps its Start button. At most 3 rows are shown (2 when there is a Today card), then an **All expeditions** link.
  - **Not reached reminder:** when an expedition has ended with peaks not reached, a quiet line (for example "2 peaks not reached") shows here (see 6A).
- **Focus mode (an expedition is in progress):** Home shows only that expedition: its name, the elapsed time, its peaks (reached with the time, or on the way) and one big Detect button. A quiet All expeditions link sits at the bottom, and a quiet **End expedition** action ends the expedition (see 6A). New expedition is not on Home in this mode. It is on the All expeditions screen, and starting another expedition from there ends this one after a confirmation. The not reached reminder is not shown in this mode.
- **Ended expeditions are not on Home.** Completed and partly completed expeditions are found in History (section 7). Home's top bar has two entries, **All expeditions** and **History**, each with a small text label. There is no bottom bar for now.
- Tapping a card or a row opens the expedition screen. Buttons such as Start and Detect act in place and do not navigate.

---

## 4. Peak data

- **Source:** OpenStreetMap, `natural=peak` nodes for Croatia.
- **Delivery:** bundled in the app as a local file (expected well under 1 MB).
- **Later (not v1):** optional on-demand region download, hosted as static files (e.g. Cloudflare R2). Only worthwhile if map tiles or more countries are added.

**Fields per peak**
- OSM ID (primary key, never match on name)
- `name`, `name:hr`, `alt_name` (all three kept for now; display rule TBD)
- latitude, longitude
- elevation in meters (`ele` tag), nullable

**Rules**
- Elevation may be missing: UI and logic must handle null, and elevation is never used in matching.
- Peaks sharing a name are distinguished in the UI by elevation and distance.
- A route stores a snapshot of its target (name, lat, lon, elevation), so the target can later be something other than an OSM peak without a migration.

---

## 5. Peak picker

- Searchable list of all bundled peaks.
- Search ignores diacritics (typing "cakovec" matches "Čakovec"; handles č ć š ž đ).
- Default sort: distance from the user if a location is available, otherwise alphabetical.
- Each row shows name and elevation.
- Two modes:
  - **Multi-select**, used when creating an expedition: a tap adds or removes a peak, and the user can pick several in one go. The first peak tapped is remembered, because it is used to suggest the expedition's name (section 3).
  - **Single select**, used to add one peak to an existing expedition (**Add peak**) and for manual entries.
- Later: filters by region or minimum elevation.

---

## 6. Detection

**6.1 Preconditions**
- Wait for a usable fix before collecting (initial target: accuracy under about 20 m). Show "Finding your location..." meanwhile.
- If location permission is denied or only approximate location is granted, explain that precise location is required.
- If no usable fix arrives within a timeout (a placeholder of 60 seconds, to be tuned on a real phone), stop and tell the user, with a Try again option.
- Keep the screen awake while finding a fix and collecting readings.
- Cancelling while finding a fix or collecting discards everything. Nothing is stored. Only a finished collection that is resolved (found or not within tolerance) counts as an attempt (see section 15, item 4).

**6.2 Reading collection**
- Collect multiple readings over a short window (e.g. 5 to 10 readings, roughly 10 seconds; "hold still").
- Store every raw reading: `lat, lon, accuracy, GPS timestamp`.

**6.3 Position estimation (undecided, both to be tested)**
- **Method A, averaging:** average readings taken in one spot, optionally weighted by accuracy.
- **Method B, triangulation-style:** readings taken at several positions around the top, combined into one estimate.
- Raw readings are always stored, so both methods can be run on the same check-ins and compared, including on old data. The final choice is deferred until tested.

**6.4 Matching**
- Compute the distance from the estimated position to each unreached peak of the expedition in progress, using the haversine formula (never raw lat/lon subtraction).
- The nearest unreached peak is the candidate. It is reached if its distance <= tolerance. If no peak is within tolerance, the result reports the distance to the nearest one.
- The readings of an attempt are stored against the candidate's route, including a failed attempt, because readings belong to a route.
- Detect never completes a route by itself: the user confirms the found peak first.
- Two peaks closer together than the tolerance are the case where the nearest could be the wrong one. It is rare, and the user's confirmation is the safeguard.

**6.5 Tolerance**
- User-configurable, with a sensible default (e.g. 50 m).
- The tolerance used is stored with each route, so the log shows what standard each climb was held to.

**6.6 Time**
- The route's date (`climbed_at`) comes from the GPS fix timestamp, not the device clock.
- Duration (see 6A) uses device clock timestamps for both start and finish, so it stays consistent even if the clock is wrong.
- All timestamps are stored as absolute UTC, so daylight saving or timezone changes cannot distort durations.

---

## 6A. Timed routes (Start button)

- A route has a state: `planned` -> `started` -> `completed`.
- Pressing **Start** on an expedition starts all its planned routes together: every one of them gets the same `started_at` (UTC) and the same GPS fix (`start_lat`, `start_lon`, `start_accuracy`). The start location is stored for later; how it is displayed is a later problem.
- `started_at` is written to the database immediately, never held only in memory, so an app kill or phone restart does not lose it.
- Several routes can be in the `started` state at once: the routes of the one expedition in progress.
- **Duration** = time of successful detection minus `started_at`. It is total elapsed time, ascent only. It includes breaks, and the UI should say so. Descent is not tracked. There is no separate expedition timer in v1. Because all routes of an expedition share one `started_at`, each peak's duration is the time since the expedition started, so a later peak shows the total time to reach it. The time between two peaks can be calculated later from the stored times.
- A failed Detect (outside tolerance) does not stop the timer.
- A started route that has not been reached is "awaiting summit" while its expedition is in progress. The user can still remove it like any planned route. When the expedition ends, it becomes "not reached" (see below).
- Pressed Start too early or too late: `started_at` can be edited afterwards.
- Forgot to press Start: the route is still valid, with no duration. It can be set by editing afterwards.
- Durations can exceed 24 hours (hut overnight), so display days and hours when needed.

**One expedition in progress at a time.** Starting another expedition opens a confirmation that says the current one will end (for example "Velebit traverse ends with 1 peak not reached"). The user can cancel. If confirmed, the current expedition ends and the new one starts.

**Ending an expedition.** An expedition ends in three ways: automatically when every route is completed; when another expedition is started (after the confirmation above); or with an **End expedition** action, a quiet action in focus mode and on the expedition screen. It asks for a confirmation first, naming the peaks that will be marked not reached. The end time is stored (`closed_at`, section 10). An ended expedition is completed (every route reached) or partly completed (at least one route not reached).

**Not reached** is derived: it is a route that is not completed in an ended expedition. It is not a route state. The expedition keeps the peak in its record, marked as not reached.

**Mark as reached (manual).** The user can open an ended expedition, from History or from the reminder, and mark a not reached peak as reached. The route becomes completed with source `manual`, no GPS data, a time the user enters, and a manual badge. It never counts toward rankings. When every route is completed, the expedition becomes completed.

**Not reached reminder.** When an expedition has ended with not reached peaks, Home (normal mode) shows a quiet line inside the app, for example "2 peaks not reached", which opens the expedition or expeditions concerned. There is no system notification: the app must not be annoying. The line goes away when the user dismisses it for that expedition ("Leave as not reached", stored as `reminder_dismissed_at`), when every peak of it has been marked reached, or N days after the expedition ended (default **7 days**, a proposal to tune). In focus mode the line is not shown, so nothing competes with the expedition in progress.

---

## 7. History screen

A list of logged routes (completed ascents).

**First version (decided in the design work):** a plain list of ended expeditions, newest first, with month headers. Each row shows the name, the date, how many peaks were reached out of the total, and a status (completed, or partly completed with how many were not reached), and opens the expedition screen. Manual entries are marked "Manual". No search, filter, sort controls, statistics or per-peak view yet. Not reaching a peak is a normal part of an expedition, so a partly completed row is worded and styled quietly, with no alarm.

**Fields shown:** date, peak name, elevation (or "n/a" if missing), duration (empty if not timed or manual), tolerance used, source (`gps` or `manual`), and the route's cover photo thumbnail if there is one.

**Views:** a flat chronological list of every ascent, a per-peak view ("climbed 3 times"), and an optional grouping by expedition. Repeat ascents appear as separate records in the flat list.

**Sorting and filtering:** by date, elevation, and name, plus basic filters.

**Actions:** edit (date, start time, notes) and delete a route, reachable from this list.

**Manual entries:** shown clearly marked, with no duration and no GPS data (those fields empty).

**Empty state:** a first-time user sees a friendly message pointing to "plan a climb".

Routes awaiting summit (started, not yet detected) appear on Home under their expedition (section 3), marked as such. **Ended expeditions are found here, not on Home:** completed ones, and partly completed ones with their not reached peaks marked. Opening a partly completed expedition lets the user mark a not reached peak as reached (section 6A).

---

## 8. Expedition management

- Rename an expedition.
- Add another peak (route) to an expedition.
- Move a route between expeditions.
- **Deleting a route:** its photos move up to the expedition level, they are not deleted.
- **Deleting an expedition:** removes all its routes and photos, after a confirmation.

---

## 9. Photos

- Photos attach to an **expedition** (general) or to a specific **route** of it. The user picks the route when attaching.
- Photos can be added from the moment the expedition is planned, before any top is reached, and later to any past expedition (for example from the gallery after getting home).
- Manual entries can have photos too.
- **Source:** the OS camera or the system photo picker. No custom camera screen.
- **Storage:** photos are copied into app storage, resized and compressed (e.g. max 2000 px, JPEG), not just referenced from the gallery. A photo deleted from the gallery therefore does not break the log.
- **Cleanup:** deleting a photo, route or expedition removes the copied files so storage is not leaked.
- **Cover photo:** one photo can be chosen as the cover, at both expedition level and route level. The cover shows as the thumbnail in lists.
- **Permissions:** the system photo picker needs no broad gallery permission. Camera permission is requested only when the user takes a photo in the app.
- **EXIF (timestamp, location):** optional. It can be used to suggest which route a photo belongs to, but is never relied on, since it is often missing or stripped.
- **Export:** the export feature must include photos, or at least warn that they are not included. Uninstalling the app loses them otherwise.
- **Storage growth:** resizing and compression keep it manageable. A storage usage warning can come later.

---

## 10. Data model (local database)

Version the schema from day one, with migrations.

**expedition**
- id (UUID)
- name
- cover_photo_id (nullable)
- notes (optional)
- planned_date (nullable; a calendar date chosen by the user, stored as a plain date and not as a UTC instant, so "today" means the user's local day)
- closed_at (nullable; a UTC instant, set when the expedition ends, see 6A)
- reminder_dismissed_at (nullable; a UTC instant, set when the user dismisses the not reached reminder for this expedition)
- created_at

`planned_date`, `closed_at` and `reminder_dismissed_at` are not in schema version 1. They are added through a real version 2 migration, on purpose, to exercise the migration workflow from ticket 1.10, and not by re-recording version 1. Any other schema change decided before then goes into the same migration.

**route** (replaces the earlier separate planned and logged climb tables; one record through its whole lifecycle)
- id (client-generated UUID, for future idempotent sync)
- expedition_id
- peak_osm_id
- peak snapshot: name, lat, lon, elevation
- state: `planned` | `started` | `completed`
- created_at
- started_at (nullable), start_lat, start_lon, start_accuracy_m (nullable)
- climbed_at (nullable until completed; GPS timestamp, used for the date)
- duration_s (nullable)
- source: `gps` | `manual`
- tolerance_m (the tolerance used; nullable, since a planned or manual route has no tolerance yet)
- estimated_lat, estimated_lon, distance_m, estimation_method (nullable until detected)
- cover_photo_id (nullable)
- notes (optional)

**reading** (raw GPS samples)
- id, route_id
- attempt_id (groups the readings from one Detect tap)
- lat, lon, accuracy_m, gps_timestamp

Failed detections (outside tolerance) may be kept as attempts with their readings, so tolerance and methods can be re-evaluated later. Retention is TBD.

**photo**
- id
- expedition_id
- route_id (nullable; null means an expedition-level photo)
- file_path (app storage)
- taken_at (nullable)
- caption (nullable, unused in v1)

---

## 11. Manual entries

- A user can add a climb manually (forgot to tap, or no GPS).
- Pick a peak from the list and enter a date. This creates a manual expedition with a manual route.
- Stored with `source = manual`, with no duration or GPS data, and clearly marked in the history.
- Manual entries can have photos.
- Manual entries must never count toward any future rankings.

---

## 12. Other decisions

- **Repeat ascents:** a new plan creates a new expedition, on a different date.
- **Multiple peaks in one day:** handled by an expedition with several routes, or by separate expeditions.
- **Elevation from GPS:** not used (too inaccurate).
- **Mock locations:** optional flag recorded on Android (`isMock`), low priority.
- **Background location:** not used. Location is read only on a button tap (detect, start).
- **Backup/export:** local-only data is lost on uninstall, so offer export and import. Not yet discussed in depth; current leaning (not a decision):
  - A manual "Export" button that produces one zip (data as JSON, plus photos) and opens the system share sheet, so the user can save it to Drive, email it, or move it to a computer.
  - A matching "Import" that restores from that zip. An export that cannot be restored is not a backup, and restoring onto a new phone is the main use case.
  - No automatic cloud backup in v1 (it would need accounts or a server, which are out of scope).
  - Android's own app backup and iOS's iCloud device backup may already preserve the local database, but behavior varies by platform and setup, so they are not relied on alone.

---

## 13. Todo / later

Moved to [todo.md](./todo.md).

---

## 14. Tech stack

**Platform:** Flutter (Dart). Android is the target for now. The iOS platform folder is generated from the start so it is ready later, but iOS is not built, tested, or released yet (it would mainly need iOS permission strings and signing).

**Repo layout:** a monorepo. The Flutter app is in `app/`, the pipeline script in `tools/peak_pipeline/`, and project docs in `project/`. A server or watch app, if built, would get their own top-level folders.

**Tooling:** the Flutter version is pinned with FVM in a single `.fvmrc` at the repo root, shared by every Dart and Flutter package in the monorepo. The package ID is `xyz.imkaem.navrh`. A Makefile wraps the common commands (run, test, build).

| Concern | Choice | Notes |
|---|---|---|
| Local database | Drift (SQLite) | Typed queries and migrations; schema versioned from day one |
| State management | Riverpod | |
| GPS | geolocator | Per-reading accuracy and timestamp, `isMocked` flag |
| Photos | image_picker, flutter_image_compress, path_provider | System camera and picker, resize to about 2000 px, copy into app storage |
| Export / import | archive (zip), share_plus, file_picker | See section 12 for the leaning |
| Peak search | In-memory filter with diacritic normalization | About 1 MB of data, so no search index is needed |

**Peak data pipeline:** a separate one-off script, written in Dart (not part of the app, run manually on a computer), that:
1. Queries OpenStreetMap via the Overpass API for Croatian `natural=peak`.
2. Keeps only the fields from section 4 (name, `name:hr`, `alt_name`, lat, lon, elevation, OSM ID).
3. Writes a JSON or SQLite asset that is bundled in the app.

Re-run it to refresh the data. The pipeline is not built yet; it will be written later. Because the app depends on its output, it is the first thing to build. After running it, spot-check a few known peaks (e.g. Sljeme, Vaganski vrh, Dinara) for sensible coordinates and heights.

**Data refresh automation (planned, not built yet)**

OpenStreetMap peak data for Croatia changes slowly (new minor tops, corrected names or heights, small position fixes), so a refresh once a month is enough. A scheduled CI job automates it:

1. A scheduled workflow (cron, monthly) runs the Dart pipeline script.
2. It writes the new peaks file into the repo.
3. If the file is unchanged, nothing happens. If it differs, the job opens a PR (e.g. with the `peter-evans/create-pull-request` action).
4. A human reviews and merges the PR. There is no auto-merge.

Assumption: the repo is hosted on GitHub, so the job is a GitHub Actions workflow. If the host is different, the idea stays the same and only the CI syntax changes.

Rules for the pipeline and the job:
- **Deterministic output:** peaks are sorted by OSM ID, with stable key order and fixed number formatting, and no "generated at" timestamp inside the file. Otherwise every run looks like a change.
- **Retries:** the script retries Overpass requests a few times on timeouts or rate limits. If it still fails, the job fails loudly and never writes partial data.
- **Sanity check:** if the new result has noticeably fewer peaks than the current file (e.g. a drop of more than a few percent), or is empty, the job fails and opens no PR, so a bad response can never wipe the data.
- **Readable PRs:** the PR description summarizes the change: peaks added, removed, and changed, listed by name. Reviewers should not have to read a raw JSON diff.
- **Upstream mistakes:** OSM vandalism or errors could appear in a PR. Manual review is the safeguard, and the reason for no auto-merge. Real errors are best fixed upstream in OSM, which the next run picks up.
- **Data version:** the file carries a data version, derived from its content or from the merge date, not generated on each run. It can be shown in the app and helps debugging.
- **Releasing:** a merged data PR is a prompt to consider an app release, not an automatic trigger. Most diffs (e.g. one corrected spelling) are not worth a release on their own. The decision stays manual for now. A threshold rule (e.g. release when there are 10 or more changes) can be added later.

**Android notes**
- Fine location permission is requested only when the user taps Start or Detect. No background location.
- The system photo picker needs no storage permission on modern Android.
- Haversine distance and the averaging method are plain Dart, with no package.

**Testing**
- Pure logic is unit-tested without a device: haversine, position averaging, route state transitions, duration calculation, diacritic search.
- GPS behavior needs a real phone. The averaging vs triangulation comparison needs real hikes.

---

## 15. Open questions

1. Averaging vs triangulation: test both on real hikes, then decide.
2. Which peak name to display (`name`, `name:hr`, `alt_name`)?
3. Default tolerance value, the accuracy threshold to start collecting, and the timeout for finding a fix (placeholder 60 seconds).
4. Retention of failed attempts and their raw readings.
5. Export and import (see section 12 for the current leaning):
   - Is the export a manually saved file, or an automatic backup to the cloud?
   - Format: a zip of JSON plus photos, or something more standard (e.g. GPX for locations)?
   - Import: is restore from the same zip required in v1?
   - Cadence: manual only, or a periodic reminder to export?
   - Photos: included by default, given they may be most of the file size?
6. **Ending an expedition.** Decided, see section 6A: automatic when every route is completed, when another expedition is started (after a confirmation), or with a quiet End expedition action in focus mode. It stores `closed_at` in the version 2 migration.
7. **Language of the app.** The peak names are Croatian. Is the app's own text English, Croatian, or both? This decides wording such as "and 2 more".
8. **A peak added to an expedition that is already in progress:** does its route start immediately, with the expedition's start time and fix, or stay planned until the user starts it?
9. **Navigation structure and a dark theme:** decided in the design work, see [design/screens.md](./design/screens.md). The visual style (light, muted, flat) is decided in ticket 2.1, and tapping a card opens the expedition screen.
10. **Several expeditions in progress at once.** Decided: only one at a time (section 6A). Starting another ends the current one after a confirmation.
11. **Which peak Detect targets** in a multi-peak expedition. Decided: the nearest unreached peak, confirmed by the user (sections 3 and 6.4). A "Not correct" option to choose another peak is future work.
12. **How long the not reached reminder stays:** the default is 7 days after the expedition ended, a proposal. Is 7 right?
13. **Marking a not reached peak as reached by hand:** which time does the form offer by default (the expedition's start, or now), and is the duration left empty or calculated from the entered time?
14. **"Not correct" after a peak is found:** the flow to choose another peak is future work.
