# na_vrh - Screens (design spec)

Status: the design for a working app is done. Six screens are defined and drawn, each approved: Home (`home-v5`, tickets 2.1 and 2.6), New expedition (`new-expedition-v1`, 2.2), Detect (`detect-v1`, 2.3), Expedition (`expedition-v1`, 2.4), All expeditions (`all-expeditions-v2`, 2.5 and 2.6) and History (`history-v1`, 2.6). More screens (Settings, Add a past climb, the not reached reminder and screen, and others) are planned later, one piece at a time. We decide piece by piece, record the decision here, and draw the HTML mockups in this folder (one folder per screen, numbered iterations, and an `index.html` showcase at phone width).

This file describes what each screen shows and how it behaves. Product behavior and the data model live in [../SPEC.md](../SPEC.md), which stays the source of truth. A decision here that changes behavior or data is listed under "Spec changes these decisions imply" and applied to SPEC.md.

## How the design work runs

The agreed plan: the user researches design first, then design tickets are written, and a separate session builds the mockups for each ticket.

1. **Research (the user).** Look at design references and decide what fits. Bring back:
   - References (screenshots or links), each with a line on what is liked or disliked. Two or three dislikes help as much as the likes.
   - A direction in a sentence or two (for example calm and minimal, or bold and outdoorsy).
   - Answers to: the app's language, light only or light and dark themes, and whether the top level is a bottom bar.

   Design needs specific to this app: it is used outdoors (glare, cold hands, maybe gloves), so large tap targets, high contrast and very little reading. The main action is one thumb tap. Battery matters, which is one reason for a dark theme.
2. **Tickets (Claude).** After the research, write design tickets for the two defined screens, Home and New expedition. Proposed, not yet confirmed: a small first ticket, **design foundations**. It holds the shared colors, type and spacing in one stylesheet, a basic set of components (the big primary button, a card, a date-chip row, a list row), and the `index.html` showcase shell. Then both screens share one style, and two sessions do not collide on the showcase. If it is skipped, the first screen ticket includes the foundations and the screens run one after the other.
3. **Mockups (a separate session per ticket).** Each session produces HTML under `project/design/`. The layout follows the budget_always showcase: one folder per screen, numbered iterations (`home-v1.html`, `home-v2.html`), and an `index.html` that previews them at phone width. The session also reports which states it drew and which questions it could not answer.
4. **Review.** The HTML is checked against the spec and the decisions in this file (states, wording, vocabulary, behavior). How it looks is the user's judgment. Iterations continue until the user is happy.
5. **Next screens.** Only after the first two are done: plan the next screens one piece at a time, as for Home and New expedition, with the same flow and fresh sessions.

**Rules for design sessions** (also in `CLAUDE.md`): no atomic development, no one-file-per-commit rule and no tests. A feature branch per ticket still applies. Mockups use realistic sample data, which is mock only. A design session does not decide product behavior. If the spec or this file is silent, it lists an open question.

**Where we are:** tickets 2.1 to 2.6 are done. The shared look and components are in `shared/tokens.css` and `shared/components.css`. The approved mockups are `home/home-v5.html`, `new-expedition/new-expedition-v1.html`, `detect/detect-v1.html`, `expedition/expedition-v1.html`, `all-expeditions/all-expeditions-v2.html` and `history/history-v1.html`. The cross-cutting behavior (one expedition at a time, how expeditions end, which peak Detect checks, confirmations, the not reached reminder) is recorded below and in SPEC.md draft v0.6. Not drawn yet, and planned after the first usable version: the not reached reminder line and screen, the quiet End expedition on Home, Settings, Add a past climb, edit forms, photos and the rest of History (see todo.md). Known mockup nits to handle in the Flutter build: Home v5's `missed` state says "4 planned" but shows 3 rows (it should say 3), three Home states scroll at 360 x 740, All expeditions v2's Back arrow still opens `home-v4`, and the top bar labels are 13 px. Still open: the app's language and a dark theme.

## Principles

- **Easy to use, little thinking.** The user plans at home, and at the trailhead they press one button.
- **Start never depends on the date.** A date can help Home decide what to show first, but every planned expedition can be started with one tap whatever its date is.
- **Order of peaks does not matter.** An expedition's routes show in the order they were added. Later, the app can sort by when each was reached.
- **Dates the user picks are calendar days,** not UTC instants. "Today" means the user's local day.
- **Confirm before anything that starts something.** Start and Detect always open a confirmation first, so nothing begins by accident. Buttons are big and Cancel is as easy to hit as Confirm.
- **The app must not be annoying.** No system notifications. A reminder is a quiet line inside the app.
- **Not reaching a peak is normal.** It is common on an expedition, so no screen makes a fuss about it: no alarm wording, no warning styling, just a plain word such as "Not reached".

## Button vocabulary

| Word | Means |
|---|---|
| **New expedition** | Create an expedition (the user picks its peaks) |
| **Add peak** | Plan another peak within an expedition |
| **Start** | Begin an expedition at the trailhead (after a confirmation). It starts all its routes together |
| **Detect** | Check that the user is at a peak's summit (after a confirmation). It checks the expedition's unreached peaks |
| **End expedition** | Close an expedition. A quiet action in focus mode. It also happens automatically (see "Cross-cutting decisions") |
| **Mark as reached** | On a not reached peak of an ended expedition: record it as reached by hand |
| **Leave as not reached** | Dismiss the not reached reminder for one expedition |

## Screen inventory

| # | Screen | Status |
|---|---|---|
| 1 | Home: now and next | Defined and drawn (`home-v4`) |
| 2 | New expedition (includes the peak picker) | Defined and drawn (`new-expedition-v1`) |
| 3 | Expedition screen: what a card or row opens. It adapts to one peak (a plain climb) or several, and to the expedition's status | Defined, ticket 2.4 |
| 4 | Route (peak) screen, opened from a peak row of a multi-peak expedition: planned, started, completed, not reached | Not started |
| 5 | Start: the confirmation sheet, in two variants (plain, and with a quiet hint that the current expedition ends). Drawn with All expeditions | Defined, ticket 2.5 (the hint is toned down in v2, ticket 2.6) |
| 6 | Detect: one screen that steps through states: confirmation, location permission, finding a fix, collecting ("stand still about 10 seconds") | Defined, ticket 2.3 |
| 7 | Detect: the result states on the same screen (a peak found and confirmed with a small "Not correct", reached, nothing within tolerance, no fix) | Defined, ticket 2.3 |
| 8 | History: first version is a plain list of ended expeditions (search, stats and per-peak views come later) | Defined, ticket 2.6 |
| 9 | Add a past climb (manual entry) | Not started |
| 10 | Edit forms (expedition, climb) | Not started |
| 11 | Adding a photo | Not started |
| 12 | Photo gallery and viewer | Not started |
| 13 | Settings | Not started |
| 14 | Export and import | Not started |
| 15 | Navigation structure | Partly decided: two labeled entries in Home's top bar (All expeditions, History), no bottom bar for now |
| 15a | All expeditions: every active expedition, planned or in progress (opened from Home) | Defined, ticket 2.5 |
| 15b | Not reached: the ended expeditions behind the reminder line, with Mark as reached and Leave as not reached | Not started |
| 16 | Confirmation dialogs | Not started |
| 17 | Empty, error and loading states | Not started |
| 18 | App icon and splash screen | Not started |

Not in the spec, and not planned unless asked for: a peak detail screen, onboarding, statistics.

## 1. Home: now and next

**Purpose:** what the user acts on today. It is not an archive. Everything finished, and the full list with search, is in History (screen 8). Home fits on one phone screen with no scrolling.

**Two modes**

1. **Normal mode (nothing in progress):**
   - **Today** (if any): a card for the expedition scheduled for today, with one big **Start** button. It shows the name and the peaks as one line of text.
   - **New expedition:** a big round button in the middle of the screen, always visible in this mode.
   - **Coming up** (at the bottom of the screen): other planned expeditions, soonest first, then the unscheduled ones, then the trips whose date has passed. Each is a compact row with just the **name, the date and a Start button**. A trip whose date has passed stays here, at the end of the list, marked "planned for <date>" and with a small "Past date" label. Because of the 3 row limit, past trips usually sit behind the All expeditions link. Nothing is hidden or deleted automatically, and every row keeps its Start button. At most 3 rows are shown (2 when a Today card is shown), then an "All expeditions" link.
   - **Not reached reminder:** one quiet line, for example "2 peaks not reached", when an expedition has ended with peaks not reached. It opens the expedition or expeditions concerned (screen 15b).
2. **Focus mode (an expedition is in progress):** Home shows only that expedition: its name, the elapsed time, its peaks (reached with the time, or on the way), and one big **Detect** button. Nothing else competes with it, so the reminder line is not shown here. A quiet "All expeditions" link at the bottom, a quiet **End expedition** action, and no New expedition button (it lives on All expeditions).

**Taps:** Start and Detect open a confirmation and act in place. Tapping a card or a row opens the expedition screen (screen 3).

**All expeditions** (a separate screen, opened from the top-right icon and from the links above): a plain list of every active expedition (planned or in progress), with New expedition at the bottom. Starting another expedition from here, while one is in progress, ends the current one after a confirmation. See "5. All expeditions" below. It is not History: ended expeditions are there.

**Cards and rows**
- A single-peak expedition shows just the peak (name, elevation), like a plain climb.
- A multi-peak expedition shows its name and its peaks. A peak is marked by shape and label, never by color alone: empty circle "Planned", half circle "On the way", check circle "Reached 08:35".
- An in-progress expedition shows the elapsed time, a progress bar with one segment per peak, and a Detect button.
- Many peaks: a planned card shows the first 3 names and "and N more". An in-progress card shows unreached peaks first, at most 3 rows, then "and N more (M reached)".

**Not on Home:** ended expeditions (completed or partly completed). They are in History.

**Empty state (nothing planned or in progress):** a short message and the New expedition button.

```
Normal mode                            Focus mode

+--------------------------+           +--------------------------+
| na_vrh              [=]  |           | na_vrh                   |
| Sat 19 Dec               |           | Sat 19 Dec               |
| +----------------------+ |           | +----------------------+ |
| | Today        3 peaks | |           | | In progress          | |
| | Velebit traverse     | |           | | Velebit traverse     | |
| | [       Start      ] | |           | |      2 h 41 min      | |
| +----------------------+ |           | | [##][##][  ] 2 of 3  | |
|                          |           | | (v) Vaganski   1757 m| |
|          ( + )           |           | | (v) Sveto brdo 1753 m| |
|      New expedition      |           | | (/) Dinara     1831 m| |
|                          |           | | [      Detect      ] | |
| +----------------------+ |           | +----------------------+ |
| | Coming up   4 planned| |           |                          |
| | [20 Dec] Sljeme [Start]|           |     All expeditions >    |
| | [9 Jan]  Dinara [Start]|           +--------------------------+
| +----------------------+ |
|   All expeditions >      |
+--------------------------+
```

**Visual direction (decided in ticket 2.1):** light, muted and flat. A soft warm-white canvas, white cards with a hairline border, a muted sage accent, and a soft terracotta for "on the way" and missed trips. No gradients or glows. Large tap targets (48 px or more) and text contrast of at least 4.5:1. A dark theme was drawn once (`home-v3`, kept in `home/`) and is not chosen. The tokens are variables, so a dark theme can be added later.

**Decided since the mockup was drawn:** see "Cross-cutting decisions" and "Mockup follow-ups" below.

## 2. New expedition

**One screen,** opened from Home's New expedition button. The peak picker is this screen's list.

```
+--------------------------------+
| <  New expedition              |
| Name  Velebit traverse         |
| When  [Today] [Tomorrow]       |
|       [Pick a date] [No date]  |
|--------------------------------|
| Search peaks...                |
| [x] Vaganski vrh      1757 m   |
| [x] Sveto brdo        1753 m   |
| [ ] Babin vrh         1740 m   |
| [ ] ...                        |
|--------------------------------|
| [    Create (2 peaks)    ]     |
+--------------------------------+
```

**Behavior**
- **Peaks:** the user picks one or more in one go. A tap adds or removes a peak. Search ignores diacritics. The list is nearest first when the location is known, and alphabetical otherwise. Each row shows name and elevation.
- **Create:** disabled until at least one peak is picked. It creates the expedition and goes back to Home, where the new card appears.
- **Date:** a quick row (Today, Tomorrow, Pick a date, No date). The default is **No date**, so planning never needs a decision.
- **Later, not at creation:** photos and notes.

**Name suggestion**

| Peaks selected | Suggested name |
|---|---|
| 1 | The peak's name, for example "Sljeme" |
| 2 | "Vaganski vrh and Sveto brdo" |
| 3 or more | The first peak tapped, then the count: "Vaganski vrh and 2 more" |

- The Name field updates live while the user picks. When the user types in it, it stops updating. If they clear it, it returns to the suggestion.
- The date is not part of the name. Repeating an expedition gives the same name on a different date, and the lists show the date.
- No regional names (such as "Velebit traverse"): the peak data has no mountain range. The user can type one.
- This is a small pure function from a list of peak names to a name, so it gets unit tests first when implemented.

## 3. Detect

Screens 6 and 7 of the inventory. Opened from the Detect button on Home (focus mode), after which this screen takes over.

**One full screen that steps through states, not several screens.** The user has to stay on it for about 10 seconds, and a sheet would be easy to dismiss by accident. Everything on it works offline.

| Id | State | What the user sees |
|---|---|---|
| D1 | `confirm` | "Detect your summit?" The expedition name and how many peaks are left, and a note that no signal is needed. Buttons: **Detect** (primary) and Cancel |
| D2 | `permission` | Shown only when precise location is off. Why precise location is needed. Buttons: Allow, and Cancel |
| D3 | `permission-denied` | Location denied, or only approximate location granted. Detect cannot work without precise location. Button: Open settings, and Cancel |
| D4 | `finding` | "Finding your location..." with the accuracy shown improving, and Cancel |
| D5 | `collecting` | "Stand still for about 10 seconds", a progress ring and the readings counted, and Cancel |
| D6 | `found` | Peak name, elevation and how far away it is. Buttons: **Confirm** (primary) and a small "Not correct" |
| D7 | `reached` | A quiet confirmation with the time and the progress ("2 of 3 reached"). Button: Done. After the last peak it says the expedition is complete |
| D8 | `not-found` | "You are 85 m from Sljeme", with the tolerance used. The expedition keeps running. Buttons: Try again and Close |
| D9 | `no-fix` | "Couldn't get a good location" after the timeout, with a short tip (a clear view of the sky). Buttons: Try again and Close |

**Decisions**
- **Cancel while finding or collecting discards everything.** Nothing is stored. Only a finished collection that is resolved counts as an attempt.
- **The fix timeout is a placeholder of 60 seconds,** to be tuned on a real phone.
- **"Not correct" is drawn as a small link only,** with nothing behind it. Choosing another peak is future work.
- **After Done (D7),** the user goes back to Home, in focus mode, or to the expedition screen once it exists. To be reconsidered then.
- **Failed attempts (D8 and D9) show nothing about stored readings.**
- **The screen stays awake** during D4 and D5.
- **Start is not part of this screen** and never blocks on location. See "Cross-cutting decisions".

## 4. Expedition screen

Screen 3 of the inventory. What a card or row opens, from Home, All expeditions and History. It answers "what is this trip and where does it stand" and holds the few actions on a trip.

**One screen that adapts,** in two ways:
- **By peak count.** A single-peak expedition with nothing extra looks like a plain climb: no peak list, just the peak (the "Expedition UI rule" in SPEC.md section 3).
- **By status:** planned, in progress, completed, or partly completed.

**Layout**

| Part | Content |
|---|---|
| Top bar | Back, the expedition name, and a "more" menu |
| Summary | Status and dates, for example "Planned Sun 20 Dec", "In progress, 2 h 10 min" (live, hours and minutes), "Completed 19 Dec" |
| Peaks | One row per peak with a marker (planned, on the way, reached with the time and duration, not reached). A multi-peak row has a chevron, drawn without a link, because the Route screen is not designed yet. An **Add peak** row sits at the bottom of active expeditions (only a button, the single-select picker is a later screen) |
| Main action | **Start** (planned) or **Detect** (in progress), with the same confirmations as on Home, acting in place. Ended expeditions have none |
| Quiet actions | **End expedition** (in progress, asks first), **Leave as not reached** (ended with not reached peaks, one action for the whole expedition) |
| "More" menu | Rename, Change date (planned only), Delete expedition |

**Not reached peaks** (ended expeditions) each have their own **Mark as reached** button on the row, acting in place by opening a sheet to enter the time. This can be adjusted later if it turns out to be wrong.

**Confirmations:** **End expedition** asks first and names the peaks that will be marked not reached, for example "Sveto brdo and Dinara will be marked not reached". **Delete expedition** always asks first and says that its peaks, times and photos are removed. Active expeditions can be deleted too.

**Decisions**
- **Start and Detect are here too,** and behave exactly as on Home.
- **Photos and notes are not in the mockup.** They belong to the photos epic, and the layout can make room later.
- **Moving a route between expeditions** is left out of the MVP (it stays in SPEC.md section 8).
- **Removing a peak** belongs on the Route screen, later. This screen only has Add peak.
- **Home focus mode.** It already shows the expedition in progress, so the in-progress version of this screen is reached from All expeditions. Whether Home's focus card links here is decided when Home v5 is planned.
- **The Mark as reached sheet** is drawn in a simple version. The default time and the duration stay open questions.

## 5. All expeditions

Screen 15a of the inventory. Opened from the top-right icon on Home and from its "All expeditions" links. The full list of active expeditions (planned or in progress), where Home only shows a sample. It is also where **New expedition** lives when an expedition is in progress, and where another expedition is started while one is running. It is not History: ended expeditions are not here.

**Layout**

| Part | Content |
|---|---|
| Top bar | Back and the title "All expeditions" |
| In progress | At most one row, pinned on top: name, elapsed time, a progress bar, and a compact **Detect** |
| Planned | One list in Home's order: soonest date first, then the undated ones, then the past dated ones. A row has the name, the date (or "No date"), the peaks on one line, and a compact **Start**. A past date reads "Planned for 12 Dec" in words with a small "Past date" label, stays in the list, and sits at the very end, below the upcoming and the undated ones. A row scheduled for today is marked "Today" |
| Bottom bar | **New expedition** (primary), fixed in place so it is always visible |

**Behavior**
- Tapping a row opens the Expedition screen. Start and Detect act in place, with the same confirmations as on Home. The list scrolls and the bottom bar does not.
- **Start sheet, two variants, both drawn with this screen.** The plain one asks "Start Sljeme?". The other adds a quiet neutral hint (a plain info icon and regular text, no warning styling, because not reaching a peak is normal) saying that the expedition in progress ends, for example "Velebit traverse ends with 1 peak not reached". The warning variant can only appear here, because Home shows only the expedition in progress in focus mode. It never appears on Home. In both, Cancel is as easy to hit as Start.
- After the user confirms Start, the app goes back to Home, which is now in focus mode on the new expedition.
- The row buttons (Start, Detect) use a compact, quieter style, so that New expedition is the only primary button.
- **No search or filter,** because the list is short. This can change if it turns out to be needed.
- **No delete here.** Delete is behind the "more" menu on the Expedition screen.
- **Empty state:** a short message and New expedition.

## 6. History

Screen 8 of the inventory. Opened from the History entry in Home's top bar. The first version is deliberately small: a plain list of ended expeditions (completed or partly completed). It is the only place a finished trip can be found again, opened, and (for a missed peak) marked as reached from its Expedition screen. It has no primary button, because it only lists.

**Layout**

| Part | Content |
|---|---|
| Top bar | Back and the title "History" |
| List | Newest first, by the date the expedition started, with a month header ("December 2026") above each month |
| Row | The name, the date, "3 of 3 peaks reached", and a status word with a marker: **Completed**, or **Partly completed** with "1 not reached". A single-peak expedition looks like a plain climb: the peak name and elevation, and the date. A manual entry carries a "Manual" label in words |
| Tap | Opens the Expedition screen |
| Empty state | A friendly message pointing to planning a climb, with a link back to Home |

**Decisions**
- **Quiet wording.** A partly completed row says "Partly completed" and "1 not reached" in the same calm style as the rest. No alarm color, icon or wording.
- **Left out of the first version:** search, filters, sort controls, statistics, the per-peak view, grouping by expedition, duration, photo thumbnails, and edit or delete from the list. They are listed in SPEC.md section 7 and the todo, and can be added as they are needed.
- **Back goes to Home** for now.
- **Manual entries** are shown ("Manual" label), but the screen for adding a past climb is not designed yet.

**Home gets a History entry.** The top bar of Home carries two entries, **All expeditions** and **History**, each an icon with a small text label under it, at least 48 px tall. They appear in every Home state, including focus mode and the first-run state, so the top bar stays stable. The quiet "All expeditions" link at the bottom of focus mode stays as it is. Whether the labels fit is checked in the mockup.

## Cross-cutting decisions

Behavior shared by several screens. The spec has the full text: SPEC.md sections 3, 6.4 and 6A.

1. **One expedition in progress at a time.** Starting another opens one confirmation that says the current one will end, for example "Velebit traverse ends with 1 peak not reached". The user can cancel. If confirmed, the current expedition ends and the new one starts.
2. **An expedition ends in three ways:** automatically when every peak is reached; when another expedition is started (after the confirmation); or with a quiet **End expedition** action in focus mode. A peak not reached in an ended expedition is simply marked **not reached**. There is no new peak state.
3. **Mark as reached.** The user can open an ended expedition (from History, or from the reminder line) and mark a not reached peak as reached by hand. It is recorded as manual, with a time the user enters, and never counts toward rankings.
4. **The not reached reminder** is a quiet line inside the app, on Home in normal mode only. No system notification, because the app must not be annoying. It goes away when the user dismisses it for that expedition ("Leave as not reached"), when every peak has been marked reached, or after N days (default 7).
5. **Active and ended.** Home and All expeditions show active expeditions (planned or in progress). History shows ended ones, completed or partly completed.
6. **Detect checks the nearest unreached peak** of the expedition in progress. The user confirms the peak found. A small "Not correct" option lets them choose another peak (future work, not drawn yet).
7. **Start and Detect ask first.** The Detect confirmation is the first state of the Detect screen, which then steps through getting ready (stand still for about 10 seconds) and the result.
   - **Start never blocks on location.** It asks for the location and takes a start fix if it can. If permission is denied or there is no fix, the expedition starts anyway, without a start fix.
8. **Taps:** Start and Detect act in place. Tapping a card or a row opens the expedition screen, which adapts to one peak (a plain climb) or several. A peak row in a multi-peak expedition opens that peak's own screen.

## Mockup follow-ups

The Home mockup (`home-v4`) was drawn before the decisions above. Ticket 2.6 (Home v5) adds the History entry in the top bar and moves the past-dated row to the end with its label. Later, after the MVP, a design ticket needs to add:
- the quiet **End expedition** action in focus mode;
- the **not reached reminder line** in normal mode, and a state that shows it;
- the **Not reached** screen the line opens (screen 15b).

The New expedition mockup is not affected.

## Spec changes these decisions imply

Applied to [../SPEC.md](../SPEC.md) (draft v0.4):
1. **Section 3 (core flow):** creating an expedition can pick several peaks at once. An optional planned date. Home shows Today and Coming up. The new button vocabulary.
2. **Section 6A (timed routes):** **Start expedition** starts all its routes together, with the same `started_at` and the same GPS fix. Each route's duration is the time since that start. Per-peak split times can be calculated later from the stored data.
3. **Section 10 (data model):** the expedition gets a nullable `planned_date`, a calendar date and not a UTC instant. It is added through a real version 2 migration, to exercise the workflow from ticket 1.10, and not by re-recording version 1. Any other schema change decided before then goes into the same migration.
4. **Section 5 (peak picker):** a multi-select mode, used by New expedition.
5. **Section 7 (history):** completed expeditions are found in History, not on Home.
6. **Section 3 (naming):** the default expedition name rule above, replacing "named after the peak".
7. **Section 15 (open questions):** the language of the app, ending an expedition, and the navigation structure.

Applied to [../SPEC.md](../SPEC.md) (draft v0.5), decided in the Home mockup. The parts still open are listed as questions 10 and 11 in SPEC.md section 15 and in the open questions below:
8. **Section 3 (Home):** Home has two modes. In normal mode it shows Today, a centered New expedition button and a short Coming up list (name, date, Start, at most 3 rows) with an All expeditions link. In focus mode, when an expedition is in progress, it shows only that expedition. This replaces "Today first, then Coming up" and "New expedition is always shown".
9. **New screen:** All expeditions, a list of every active expedition (planned or in progress).

Applied to [../SPEC.md](../SPEC.md) (draft v0.6), the cross-cutting decisions:
10. **Section 2:** the terms active expedition, ended expedition (completed or partly completed), and All expeditions as the active ones.
11. **Section 3:** Start and Detect open a confirmation. Detect compares with the unreached peaks and the user confirms the peak found. Home gets the not reached reminder line, a quiet End expedition action in focus mode, and ended expeditions are not on Home. Tapping a card opens the expedition screen.
12. **Section 6.4:** matching against the expedition's unreached peaks, the nearest is the candidate, readings of a failed attempt attach to the candidate's route, and the user confirms.
13. **Section 6A:** one expedition in progress at a time, the three ways to end, "not reached" as a derived status, Mark as reached (manual), and the not reached reminder with its dismissal and 7 day default.
14. **Section 7:** ended expeditions, including partly completed ones, are in History.
15. **Section 10:** the expedition gets `closed_at` and `reminder_dismissed_at`, added in the same version 2 migration as `planned_date`.

## Open questions

- **Language of the app.** The peak names are Croatian. Is the app's own text English, Croatian, or both? This decides wording such as "and 2 more" or "i još 2".
- **Navigation structure.** For now Home's top bar has two labeled entries (All expeditions and History) and there is no bottom bar. Where Settings goes, and whether Back from History should sometimes go straight Home, is decided as we go.
- **Visual style:** light, muted and flat is drawn and approved for Home (see Home above). Whether the app also gets a dark theme is still open.
- **How long the not reached reminder stays:** 7 days is a proposal. Is it right?
- **Marking a peak as reached by hand:** which time does the form offer by default, and is the duration left empty or calculated?
- **"Not correct" after a peak is found:** choosing another peak is future work.
- **Detect timeout:** 60 seconds for finding a fix is a placeholder, to be tuned on a real phone.
- **Mark as reached sheet:** which time does it offer by default, and is the duration left empty or calculated? (Same as the question above, now drawn in ticket 2.4.)
- **Where Done leads after a Detect:** Home for now. Reconsider once the expedition screen exists.
- **A peak added to an expedition that is already in progress.** Start starts all routes together, so a route added later has no start. Does it start immediately, with the expedition's start time and fix, or stay planned until the user starts it? (Also recorded as open question 8 in SPEC.md.)
- **New expedition in focus mode.** Now it is only on All expeditions, and starting another ends the current one after a confirmation. Should a small "+" stay in the top bar?
- **What "and N more" does:** expand in place, or open the expedition.
- **Elapsed time format:** hours and minutes (drawn), or with seconds.
- **Wording of a started, unreached peak.** The mockup says "On the way".
