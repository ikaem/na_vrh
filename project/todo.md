# na_vrh - Todo

Items that are not scheduled into an epic yet. Moved here from [SPEC.md](./SPEC.md) section 13.

## Top priority

- [ ] **Decide designs.**
  - [ ] Decide the screens of the app (which screens exist and how they connect).
  - [ ] Design those screens as HTML mockups in `project/design/`, iterating until happy. Same approach as the budget_always design showcase: one folder per screen type, numbered iterations, and an `index.html` showcase that previews them at phone width.
  - Progress and the plan: see [project/design/screens.md](./design/screens.md). Six screens are defined (Home, New expedition, Detect, Expedition, All expeditions, History), with design tickets 2.1 to 2.6 in `project/tickets/epic_2/`.

## After the MVP (relatively high priority)

- [ ] **Design work deferred from the MVP screens.** Not needed for a working app, drawn later:
  - The not reached reminder line on Home (normal mode), and the Not reached screen it opens (screen 15b).
  - The quiet End expedition action on Home in focus mode (it already exists on the Expedition screen).
  - The rest of History: search, filters, sort controls, statistics, the per-peak view, grouping by expedition, edit and delete from the list.
  - Add a past climb (manual entry), edit forms, Settings, Export and import, photos, empty, error and loading states, app icon and splash.

- [ ] **Test mode: recognize anything as any peak.** A mode where Detect can be made to succeed as any peak, so the app can be tried and demoed away from the mountains. Not thought through yet. Questions for when it is picked up: how it is switched on (a debug build flag, a hidden Settings toggle, or a fake location the user picks), whether the user picks the peak or Detect resolves a chosen one, how to keep its readings and reached peaks clearly marked and out of rankings (like manual entries), and how to keep test data out of the real History or let the user wipe it.

## Later

- [ ] Detect a peak that is not in the expedition, and offer to add it. Low priority. Use case: on a hike there is sometimes time for a quick detour to an unplanned peak, and the user wants it logged without planning it first. When Detect finds a peak that is not one of the expedition's unreached peaks, the result offers to add it to the expedition (as a reached peak). Not thought through yet. Questions for when it is picked up:
  - This changes the decision that Detect only compares against the expedition's unreached peaks (SPEC.md section 3 and 6.4). Compare against the nearest of all peaks as a second step, only when nothing in the expedition is within tolerance? Or always against all, with the expedition's own peaks winning ties?
  - Peak matching ambiguity returns (nearby tops, duplicate names, ridge summits), which the current design avoids on purpose. How is it handled, and does it need the "Not correct" flow (choosing another peak) to exist first?
  - What does it do to the expedition: add a route that is already completed, with the detection's readings and no start time? How do its time and duration show on the Expedition screen?
  - The Detect result screen needs a new state ("You are at X, not part of this expedition. Add it?"), and the same question for a single-peak expedition.
  - Does the expedition's status change (for example a completed expedition gaining a peak)?
- [ ] Localization (translating the app into other languages). Not thought through yet, only captured. Questions for when it is picked up: which languages, whether the app follows the phone's language or has its own setting, how peak names are shown (the data has several name tags, see SPEC.md section 15 item 2), and how wording such as "and 2 more" is handled per language. The app's text is English for now.

- [ ] Statistics on the history screen (totals, unique peaks, highest peak).
- [ ] Pause button for timed routes, to separate moving time from total time. Low priority. Use case: when resting, the user pauses the climb in the app, so breaks don't count. Not thought through yet: whether it pauses the whole expedition (all its routes share one start), how the elapsed time and the durations on the Expedition screen show it (they currently say "include breaks"), and what Detect does while paused.
- [ ] Notifications, e.g. a reminder for a route started many hours ago. Not wanted for the "not reached" reminder: the app must not be annoying, so that reminder is a quiet line inside the app. System notifications only if a clear need appears.
- [ ] Showing the start location (stored in v1, display is not designed yet).
- [ ] Photo captions.
- [ ] Handling EXIF location data in exported or shared photos (strip or warn), once sharing exists.
- [ ] Destinations that are not peaks (free-form points).
- [ ] Automatic cloud backup (needs accounts or a server).
- [ ] Multi-device sync (client UUIDs already allow idempotent sync).
- [ ] Server and personal web dashboard for each user. An idea only, nothing is decided or designed yet. Each user would have their own account, upload their data from the app, and explore it in a nice browser environment, with graphics, images and so on. Questions for when it is picked up: accounts and auth, what gets uploaded (routes, readings, photos), how it relates to cloud backup and multi-device sync above (probably the same server), what the dashboard shows, and hosting.
- [ ] Figure out how to support other countries: peaks, maps, and per-country config. Not designed yet. Maybe the user picks countries from a dropdown or list, and the app downloads what that country needs. Things to figure out:
  - What a "country pack" contains: the peaks file for the country, map data (maps are a v1 non-goal, see SPEC.md), and any per-country config (for example which name tag to show, such as `name:hr`).
  - Where packs are hosted and how the app downloads them. SPEC.md suggests static files, for example on Cloudflare R2, and notes this only pays off once maps or more countries exist.
  - Generalizing the peak data pipeline (epic 3) to run per country, and the monthly refresh job (epic 12) to cover each country.
  - The user experience: choosing countries up front, downloading before a trip, and removing a country to free storage.
  - What happens to logged climbs when a country pack is removed. The route snapshot of the peak (SPEC.md section 4) should keep old climbs readable, but this needs checking.
  - Peak identity across countries: OSM IDs are global, so they should stay unique, but peaks near borders may fall under two countries.
  - Search and the peak picker with several countries loaded (SPEC.md section 5).
- [ ] Rankings (manual entries excluded).
- [ ] Peak picker filters by region or minimum elevation.
- [ ] Smartwatch companion app (Wear OS first). Notes from the discussion (verify current Flutter and Wear OS status before deciding):
  - Flutter runs on Wear OS (it is Android), but has no official support or Wear-specific widgets. Alternative: a native Kotlin app with Compose for Wear OS. Apple Watch would need native Swift (not relevant while Android-only).
  - Connection: start with the Wear OS Data Layer link to the paired phone (works offline). A server is only needed for watch-without-phone (LTE) or other devices on the same data.
  - Realistic watch features: Start a route, Detect, see today's planned routes. Not photos, search, or history.
  - The watch has the same offline problem as the phone: it needs its own local copy of the peaks and routes, and syncs when it can.
  - GPS only on a tap (as in the phone app) keeps battery use low.
  - Sync will need `updated_at` and a deleted flag (instead of removing rows) on the synced tables. Can be added later through the migration system. UUID IDs are already in place.
  - If the watch app is Flutter, the pure Dart logic (haversine, averaging, route state, duration) can be shared. If native Kotlin, it has to be rewritten or stay on the phone.
  - No schema or ticket changes needed now.
- [ ] Install a separate JDK (17 or newer) and use it for Android builds, instead of relying on the JDK bundled with Android Studio.
  - Why: on this machine Flutter found its JDK only through Android Studio's snap install. Flutter locates Android Studio through `~/.cache/Google/AndroidStudio*/.home`, and each file points to a specific snap revision. After a snap update deletes the old revision, those files point to a missing folder, Flutter finds no JDK, and builds fail with "JAVA_HOME is not set" until Android Studio is started once (this happened on 2026-11-16).
  - What: install a JDK (for example an OpenJDK package), then tell Flutter to use it with `fvm flutter config --jdk-dir <path>` or set `JAVA_HOME`.
  - Then: update the JDK requirement in `app/README.md` to say which JDK to use and how Flutter is pointed at it.
