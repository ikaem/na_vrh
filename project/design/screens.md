# na_vrh - Screens (design spec)

Status: in progress. Two screens are defined so far (Home, New expedition). Both are drawn: Home (`home-v4`, ticket 2.1) and New expedition (`new-expedition-v1`, ticket 2.2), each approved. We decide piece by piece, record the decision here, and draw the HTML mockups later in this folder (one folder per screen, numbered iterations, and an `index.html` showcase at phone width). No tickets are written for the design work yet.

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

**Where we are:** Home and New expedition are defined. Ticket 2.1 (Home mockup and the shared design foundations) is done: `project/design/home/home-v4.html` is the approved look, with the shared `shared/tokens.css` and `shared/components.css`. Ticket 2.2 (New expedition mockup) is done: `project/design/new-expedition/new-expedition-v1.html` is approved, and added the form components (text field, date chips, search field, selectable peak row, action bar) to `shared/components.css`. Still open: the app's language, a dark theme, and the navigation structure.

## Principles

- **Easy to use, little thinking.** The user plans at home, and at the trailhead they press one button.
- **Start never depends on the date.** A date can help Home decide what to show first, but every planned expedition can be started with one tap whatever its date is.
- **Order of peaks does not matter.** An expedition's routes show in the order they were added. Later, the app can sort by when each was reached.
- **Dates the user picks are calendar days,** not UTC instants. "Today" means the user's local day.

## Button vocabulary

| Word | Means |
|---|---|
| **New expedition** | Create an expedition (the user picks its peaks) |
| **Add peak** | Plan another peak within an expedition |
| **Start** | Begin an expedition at the trailhead. It starts all its routes together |
| **Detect** | Check that the user is at a peak's summit |
| **End expedition** | Close an expedition. Not decided yet (see open questions) |

## Screen inventory

| # | Screen | Status |
|---|---|---|
| 1 | Home: now and next | Defined and drawn (`home-v4`) |
| 2 | New expedition (includes the peak picker) | Defined and drawn (`new-expedition-v1`) |
| 3 | Expedition detail | Not started |
| 4 | Route (climb) detail: planned, started, completed | Not started |
| 5 | Start at the trailhead, and the in-progress view | Not started (next) |
| 6 | Detect: getting ready (location permission, finding a fix, hold still) | Not started |
| 7 | Detect: result (reached, not reached, no fix) | Not started |
| 8 | History: all expeditions and ascents, with search | Not started |
| 9 | Add a past climb (manual entry) | Not started |
| 10 | Edit forms (expedition, climb) | Not started |
| 11 | Adding a photo | Not started |
| 12 | Photo gallery and viewer | Not started |
| 13 | Settings | Not started |
| 14 | Export and import | Not started |
| 15 | Navigation structure | Not decided |
| 15a | All expeditions: every expedition that is not completed (opened from Home) | Placeholder drawn only, not designed |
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
   - **Coming up** (at the bottom of the screen): other planned expeditions, soonest first, then the unscheduled ones. Each is a compact row with just the **name, the date and a Start button**. A trip whose date has passed stays here, marked "planned for <date>". Nothing is hidden or deleted automatically, and every row keeps its Start button. At most 3 rows are shown (2 when a Today card is shown), then an "All expeditions" link.
2. **Focus mode (an expedition is in progress):** Home shows only that expedition: its name, the elapsed time, its peaks (reached with the time, or on the way), and one big **Detect** button. Nothing else competes with it. A quiet "All expeditions" link at the bottom, and no New expedition button (it lives on All expeditions).

**All expeditions** (a separate screen, opened from the top-right icon and from the links above): a plain list of every expedition that is not completed, with New expedition at the bottom. Not designed yet. It is not History.

**Cards and rows**
- A single-peak expedition shows just the peak (name, elevation), like a plain climb.
- A multi-peak expedition shows its name and its peaks. A peak is marked by shape and label, never by color alone: empty circle "Planned", half circle "On the way", check circle "Reached 08:35".
- An in-progress expedition shows the elapsed time, a progress bar with one segment per peak, and a Detect button.
- Many peaks: a planned card shows the first 3 names and "and N more". An in-progress card shows unreached peaks first, at most 3 rows, then "and N more (M reached)".

**Not on Home:** completed expeditions.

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

**Not decided:** what tapping a card opens (probably the expedition detail, screen 3), how an expedition is ended, which peak Detect targets, and whether more than one expedition can be in progress (see open questions).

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
9. **New screen:** All expeditions, a list of every expedition that is not completed.

## Open questions

- **Ending an expedition.** Options: derived only (it leaves Home when every route is completed); an explicit End expedition button; or both (automatic when all are done, plus End when some are unfinished). Parked. If it needs a stored `closedAt`, it goes into the same version 2 migration.
- **Language of the app.** The peak names are Croatian. Is the app's own text English, Croatian, or both? This decides wording such as "and 2 more" or "i još 2".
- **Navigation structure.** A bottom bar (for example Home, History, Settings) or something else.
- **Visual style:** light, muted and flat is drawn and approved for Home (see Home above). Whether the app also gets a dark theme is still open.
- **Whether a single-route expedition opens the route detail directly,** skipping the expedition detail.
- **A peak added to an expedition that is already in progress.** Start starts all routes together, so a route added later has no start. Does it start immediately, with the expedition's start time and fix, or stay planned until the user starts it? (Also recorded as open question 8 in SPEC.md.)
- **Several expeditions in progress at once.** Focus mode shows one. Can more than one be running, and can another be started while one runs (from All expeditions)?
- **Which peak Detect targets** in a multi-peak expedition: the next peak in the order added, or the nearest unreached peak by GPS (which fits "order of peaks does not matter").
- **New expedition in focus mode.** Now it is only on All expeditions. Should a small "+" stay in the top bar?
- **What "and N more" does:** expand in place, or open the expedition.
- **Elapsed time format:** hours and minutes (drawn), or with seconds.
- **Wording of a started, unreached peak.** The mockup says "On the way".
