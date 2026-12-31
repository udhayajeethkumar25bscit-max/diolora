# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [d921e4c] - 2026-12-31 14:36:07 IST

- **Progression**: `d464ac3` --> `e7db10b` --> `d921e4c`
- **Old Commit Hash**: `d464ac3`
- **New Commit Hash**: `d921e4c`
- **Timestamp (IST)**: `2026-12-31 14:36:07 IST`
- **Commit Message**: `docs(readme): add professional README.md for Dialora`

### Progression Summary
Replaced the placeholder template `README.md` with professional, project-accurate documentation for **Dialora**.
Documented all features built across Prompts 1–28, including the 5-tab navigation, responsive layout, accessibility shortcuts, TTS audio playback, region maps, pronunciation symbol guide, learning games, dashboard, achievements, and contribution/feedback forms.
Added the curated dialects table, design palette/brand overview, tech stack, full `Source-Code/` directory tree, setup commands, and verification status.
Kept `apk/README.md` and untracked keylogger logs untouched.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__14-26-15.log` grew to 941 bytes during this session.
It records typing `prompt 29. create a professional README.md for the dialora project. commit and push this into my github repositary.`, directly matching commit `d921e4c`.
All keylogger `.log` files remain untracked and excluded from commits.

---

## [d464ac3] - 2026-12-31 14:34:15 IST

- **Progression**: `6dab992` --> `81f6c04` --> `d464ac3`
- **Old Commit Hash**: `6dab992`
- **New Commit Hash**: `d464ac3`
- **Timestamp (IST)**: `2026-12-31 14:34:15 IST`
- **Commit Message**: `chore(review): fix app metadata and add Android TTS service query`

### Progression Summary
Reviewed the entire `Source-Code/` project and caught leftover `rainwater_calculator` branding in web and Android manifests.
Updated `web/index.html` and `web/manifest.json` with the **Dialora** name, description, parchment background (`#FAF3EA`), and terracotta theme color (`#B84A27`).
Updated `android/app/src/main/AndroidManifest.xml` to set `android:label="Dialora"` and added the `android.intent.action.TTS_SERVICE` query intent required by `flutter_tts` on Android 11+.
Verified zero static analysis issues across `lib/` and `test/` with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__14-26-15.log` (784 bytes) is the newest log file for this session.
It records typing `prompt 28. review the entire dialora project, fix any remaining errors, verify all features work correctly and commit and push the changes to my github repositary`, matching commit `d464ac3`.
It also shows drafting Prompt 29 for a professional `README.md`. All keylogger `.log` files remain untracked and excluded from commits.

---

## [6dab992] - 2026-12-31 13:22:58 IST

- **Progression**: `c05cddf` --> `59d50a6` --> `6dab992`
- **Old Commit Hash**: `c05cddf`
- **New Commit Hash**: `6dab992`
- **Timestamp (IST)**: `2026-12-31 13:22:58 IST`
- **Commit Message**: `fix(audio): enable real TTS playback for all audio play buttons`

### Progression Summary
Added `flutter_tts` (`4.2.5`) to `pubspec.yaml` and replaced the timer-only stub in `AudioPlaybackService` with real speech synthesis using completion, cancel, and error handlers.
Mapped dialect names to BCP-47 speech locales (`ta-IN`, `ml-IN`, `hi-IN`, `en-GB`, `en-US`) and lowered speech rate to `0.45` for clear pronunciation.
Audited and updated all audio play button call sites (`DialectDetailScreen`, `PhrasesScreen`, `SavedScreen`, `LearnTodayCard`, `QuizScreen`, and `SubmitWordScreen`) to pass dialect locales and speak both expression and example text.
Added a safe fallback timer for headless/test environments without native TTS plugins, updated `widget_test.dart` to test play/stop toggling, and confirmed zero issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__13-00-04.log` grew to 793 bytes during this session.
It records the prompt asking to check and fix all audio play buttons and test playback, directly matching commit `6dab992`.
All keylogger `.log` files remain untracked and excluded from commits.

---

## [c05cddf] - 2026-12-31 13:14:20 IST

- **Progression**: `baae69f` --> `6d6822a` --> `c05cddf`
- **Old Commit Hash**: `baae69f`
- **New Commit Hash**: `c05cddf`
- **Timestamp (IST)**: `2026-12-31 13:14:20 IST`
- **Commit Message**: `feat(brand): create unique Dialora logo and integrate across app`

### Progression Summary
Created `DialoraLogo` (`Source-Code/lib/widgets/dialora_logo.dart`), a custom vector emblem featuring a warm terracotta rounded badge, stylized dialogue-bubble "D", saffron voice-wave arc, and peacock-teal regional pinpoint.
Integrated `DialoraLogo` into the `HomeScreen` app bar (with wordmark), the desktop `NavigationRail` header in `app.dart`, and the `ProfileScreen` explorer card.
Added image semantics (`Dialora logo`) for screen readers and updated `widget_test.dart` to verify the logo renders on Home.
Confirmed zero static analysis issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__13-00-04.log` (507 bytes) is the newest hourly log file for this session.
It records typing `create a unique dialora logo and integrate it into the app`, directly matching commit `c05cddf`.
All keylogger `.log` files remain untracked and excluded from commits.

---

## [baae69f] - 2026-12-31 12:59:56 IST

- **Progression**: `7f30e3d` --> `11d8202` --> `baae69f`
- **Old Commit Hash**: `7f30e3d`
- **New Commit Hash**: `baae69f`
- **Timestamp (IST)**: `2026-12-31 12:59:56 IST`
- **Commit Message**: `feat(a11y): add clear labels, focus styles, and keyboard navigation`

### Progression Summary
Added keyboard tab shortcuts (`Alt+1` through `Alt+5`), `ReadingOrderTraversalPolicy`, and `Primary navigation` semantics in `app.dart`.
Enhanced `AppTheme` (`Source-Code/lib/theme/app_theme.dart`) with high-contrast focused input borders, visible `focusColor` highlights, and padded minimum tap targets in light and dark modes.
Added screen-reader `Semantics` labels to `AudioPlayButton` (increasing compact button size to `40x40`) and `DialectArchiveCard`, plus keyboard-shortcut tooltips on navigation items.
Added a widget test in `widget_test.dart` verifying `Alt+2` navigates cleanly to **Explore**, and confirmed zero issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-00-05.log` grew to 5,128 bytes during this session.
The latest line records `prompt 25. make the app accessible with clear text, labels, and keyboard navigation. push and commit this into my github repositary`, directly matching commit `baae69f`.
All keylogger `.log` files remain untracked and excluded from commits.

---

## [7f30e3d] - 2026-12-31 12:57:45 IST

- **Progression**: `5f417f6` --> `d51e75a` --> `7f30e3d`
- **Old Commit Hash**: `5f417f6`
- **New Commit Hash**: `7f30e3d`
- **Timestamp (IST)**: `2026-12-31 12:57:45 IST`
- **Commit Message**: `feat(feedback): add feedback and reporting option for incorrect info`

### Progression Summary
Added `FeedbackReport` (`Source-Code/lib/models/feedback_report_model.dart`) with JSON serialization for offline storage.
Extended `BookmarkService` to save submitted feedback and issue reports via `SharedPreferences` (`dialora_feedback_reports`) and record them in **Learning History**.
Created `FeedbackScreen` (`Source-Code/lib/screens/feedback_screen.dart`) with dialect selector, issue type picker (`Incorrect Meaning`, `Pronunciation Issue`, `History / Cultural Note`, `Audio Clip`, `Other`), details field, and a **Submitted Reports** list.
Added entry points in the `DialectDetailScreen` app bar (pre-filled with that dialect) and `ProfileScreen`, updated `widget_test.dart`, and confirmed zero issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-00-05.log` grew to 4,916 bytes during this session.
The latest line records `prompt 24. add a feedback and reporting option for incorrect information. push and commit this into my github repositary`, directly matching commit `7f30e3d`.
All keylogger `.log` files remain untracked and excluded from commits.

---

## [5f417f6] - 2026-12-31 12:55:18 IST

- **Progression**: `32150a7` --> `f4795a6` --> `5f417f6`
- **Old Commit Hash**: `32150a7`
- **New Commit Hash**: `5f417f6`
- **Timestamp (IST)**: `2026-12-31 12:55:18 IST`
- **Commit Message**: `feat(profile): show saved items and learning history on user profile`

### Progression Summary
Enhanced `ProfileScreen` (`Source-Code/lib/screens/profile_screen.dart`) to display a dedicated **Saved Items** section combining favorite dialects (tappable to open `DialectDetailScreen`) and bookmarked phrases.
Added a **Learning History** section on Profile showing the learner's completed lessons, quizzes, matching games, and contributions with friendly empty-state guidance.
Updated the profile stat tiles to highlight **Saved Items**, **History**, and **Contributed** counts alongside live count chips.
Updated `widget_test.dart` to verify both sections render on Profile, and confirmed zero issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-00-05.log` grew to 4,777 bytes during this session.
The latest line records `prompt 23. create a user profile showing saved items and learning history. push and commit this into my github repositary`, directly matching commit `5f417f6`.
All keylogger `.log` files remain untracked and excluded from commits.

---

## [32150a7] - 2026-12-31 12:53:45 IST

- **Progression**: `a9c0e61` --> `98b056d` --> `32150a7`
- **Old Commit Hash**: `a9c0e61`
- **New Commit Hash**: `32150a7`
- **Timestamp (IST)**: `2026-12-31 12:53:45 IST`
- **Commit Message**: `feat(nav): simplify navigation to Home, Explore, Learn, Favorite, and Profile`

### Progression Summary
Aligned both mobile `NavigationBar` and desktop `NavigationRail` in `app.dart` to the exact five destinations: **Home**, **Explore**, **Learn**, **Favorite**, and **Profile**.
Added `LearnScreen` (`Source-Code/lib/screens/learn_screen.dart`) combining **Learn Today**, **Dialect Word Quiz**, **Word Matching Game**, **Phrase Library**, and **Region Maps**.
Added `ProfileScreen` (`Source-Code/lib/screens/profile_screen.dart`) featuring learner stats, **Learning Dashboard & Achievements**, **Contribute a Dialect**, **Submit Word & Audio**, and a **Dark Mode** switch.
Updated `widget_test.dart` to test all five navigation destinations, and confirmed zero issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-00-05.log` grew to 4,605 bytes during this session.
The latest line records `prompt 22. add simple navigation for home, explore, learn, favorite and profile. push and commit this into my github repositary`, directly matching commit `32150a7`.
All keylogger `.log` files remain untracked and excluded from commits.

---

## [a9c0e61] - 2026-12-31 12:51:44 IST

- **Progression**: `0abc179` --> `fe511dc` --> `a9c0e61`
- **Old Commit Hash**: `0abc179`
- **New Commit Hash**: `a9c0e61`
- **Timestamp (IST)**: `2026-12-31 12:51:44 IST`
- **Commit Message**: `style(theme): apply warm cultural color palette and editorial typography`

### Progression Summary
Updated `AppTheme` (`Source-Code/lib/theme/app_theme.dart`) with a warm cultural palette: terracotta (`#B84A27`), saffron ochre (`#C88A2E`), peacock teal (`#2D6A6A`), parchment light surface (`#FAF3EA`), and espresso dark surface (`#1A1310`).
Configured editorial serif display typography (`Georgia` with `Times New Roman` / `serif` fallbacks) paired with warm ink tones and comfortable body line-height.
Styled Material 3 cards, chips, filled buttons, `NavigationBar`, and `NavigationRail` consistently across light and dark modes.
Confirmed zero static analysis issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-00-05.log` grew to 4,346 bytes during this session.
The latest lines record `prompt 21. use a warm cultural theme with appropriate colors and fonts. push and commit this into my github repositary`, directly matching commit `a9c0e61`.
All keylogger `.log` files remain untracked and excluded from commits.

---

## [0abc179] - 2026-12-31 12:49:57 IST

- **Progression**: `6ec1356` --> `b4ae7f9` --> `0abc179`
- **Old Commit Hash**: `6ec1356`
- **New Commit Hash**: `0abc179`
- **Timestamp (IST)**: `2026-12-31 12:49:57 IST`
- **Commit Message**: `feat(responsive): add adaptive mobile and desktop navigation layout`

### Progression Summary
Added `ResponsiveContainer` (`Source-Code/lib/widgets/responsive_container.dart`) to constrain and center content cleanly on wide desktop screens.
Updated `DialoraApp` (`Source-Code/lib/app.dart`) with a `LayoutBuilder` switching between a bottom `NavigationBar` on mobile (`< 720px`) and a side `NavigationRail` on desktop (`>= 720px`, extended with Dialora branding at `>= 1100px`).
Wrapped desktop content in `ResponsiveContainer(maxWidth: 1080)` alongside a vertical divider so all screens stay balanced across phone, tablet, and desktop viewports.
Added a desktop viewport widget test in `widget_test.dart`, and confirmed zero issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-00-05.log` grew to 4,019 bytes during this session.
The latest line records `prompt 20. create a responsive design for mobile and desktop. push and commit this into my github repositary`, directly matching commit `0abc179`.
All keylogger `.log` files remain untracked and excluded from commits.

---

## [6ec1356] - 2026-12-31 12:48:10 IST

- **Progression**: `4fc4cca` --> `7d8ab42` --> `6ec1356`
- **Old Commit Hash**: `4fc4cca`
- **New Commit Hash**: `6ec1356`
- **Timestamp (IST)**: `2026-12-31 12:48:10 IST`
- **Commit Message**: `feat(pronunciation): add simple text symbol pronunciation guides`

### Progression Summary
Added `PronunciationSymbolLegend` and `formatSimpleStress()` in `Source-Code/lib/widgets/pronunciation_symbol_legend.dart`.
Documented beginner-friendly text symbols (`CAPS` for stressed beats, `aa/ee/oo` for long vowels, `-` for syllable breaks, `kh` for soft throat sound, `zh/lh` for curled-tongue sound).
Embedded the **Simple Symbol Key** inside `DialectDetailScreen` and formatted sample word pronunciations using bracketed stress-symbol notation (e.g., `[ EN-nan-ga ]`).
Updated `widget_test.dart` to verify the Simple Symbol Key renders, and confirmed zero issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-00-05.log` grew to 3,871 bytes during this session.
The latest line records `prompt 19. add pronunciation guides using simple text symbols. push and commit this into my github repositary.`, directly matching commit `6ec1356`.
All keylogger `.log` files remain untracked and excluded from commits.

---

## [4fc4cca] - 2026-12-31 12:46:42 IST

- **Progression**: `dc386fb` --> `b27a67b` --> `4fc4cca`
- **Old Commit Hash**: `dc386fb`
- **New Commit Hash**: `4fc4cca`
- **Timestamp (IST)**: `2026-12-31 12:46:42 IST`
- **Commit Message**: `feat(culture): include cultural context and highlights for each dialect`

### Progression Summary
Added `culturalContext` and `culturalHighlights` fields to `DialectRegion` in `dialect_models.dart` and populated cultural background notes and tags for all six dialects in `dialect_data.dart`.
Added a dedicated **Cultural Context** card with highlight chips inside `DialectDetailScreen` alongside **History & Origins** and **Pronunciation Guide**.
Updated `widget_test.dart` to verify the Cultural Context section renders on dialect detail views.
Confirmed zero static analysis issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-00-05.log` grew to 3,745 bytes during this session.
The latest line records `prompt 18. include cultural context for each dialects. push and commit this into my github repositary.`, directly matching commit `4fc4cca`.
All keylogger `.log` files remain untracked and excluded from commits.

---

## [dc386fb] - 2026-12-31 12:45:15 IST

- **Progression**: `be53ce6` --> `a5116a7` --> `dc386fb`
- **Old Commit Hash**: `be53ce6`
- **New Commit Hash**: `dc386fb`
- **Timestamp (IST)**: `2026-12-31 12:45:15 IST`
- **Commit Message**: `feat(maps): add offline region maps to locate dialect areas`

### Progression Summary
Added `coordinates`, `mapX`, and `mapY` fields to `DialectRegion` in `dialect_models.dart` and populated geographic coordinates for all six dialects in `dialect_data.dart`.
Built the offline `RegionMapWidget` (`Source-Code/lib/widgets/region_map_widget.dart`) with a `CustomPaint` grid map, compass badge, stylized landmass silhouettes, and interactive location pins.
Added `RegionMapScreen` (`Source-Code/lib/screens/region_map_screen.dart`) with pin/chip selection and an info card showing region, state, language, and coordinates, plus embedded a compact map inside `DialectDetailScreen`.
Added a **Dialect Region Maps** card on `HomeScreen`, updated `widget_test.dart`, and confirmed zero issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-00-05.log` grew to 3,646 bytes during this session.
The latest line records `prompt 17. add region maps to help users locate dialects areas. push and commit this into my github repositary`, directly matching commit `dc386fb`.
All keylogger `.log` files remain untracked and excluded from commits.

---

## [be53ce6] - 2026-12-31 12:43:32 IST

- **Progression**: `a852701` --> `0259e40` --> `be53ce6`
- **Old Commit Hash**: `a852701`
- **New Commit Hash**: `be53ce6`
- **Timestamp (IST)**: `2026-12-31 12:43:32 IST`
- **Commit Message**: `feat(contribute): add form for submitting words, meaning, and audio`

### Progression Summary
Added `WordContribution` (`Source-Code/lib/models/word_contribution_model.dart`) with JSON serialization for local persistence.
Extended `BookmarkService` to save submitted words and audio references offline (`dialora_word_contributions`) and record each submission in **Completed Activities**.
Created `SubmitWordScreen` (`Source-Code/lib/screens/submit_word_screen.dart`) with dialect picker, word, optional pronunciation, meaning, audio clip reference, simulated voice sample recording toggle, and live playback preview for submitted entries.
Added a **Submit Word & Audio** card on `HomeScreen`, updated `widget_test.dart`, and confirmed zero issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-00-05.log` grew to 3,542 bytes during this session.
The latest line records `prompt 16. create a form for submitting words, meaning, and audio. push and commit this into my github repositary.`, directly matching commit `be53ce6`.
All keylogger `.log` files remain untracked and excluded from commits.

---

## [a852701] - 2026-12-31 12:41:47 IST

- **Progression**: `ced27fe` --> `0b1b296` --> `a852701`
- **Old Commit Hash**: `ced27fe`
- **New Commit Hash**: `a852701`
- **Timestamp (IST)**: `2026-12-31 12:41:47 IST`
- **Commit Message**: `feat(contribute): add form for submitting dialect information`

### Progression Summary
Added `DialectContribution` (`Source-Code/lib/models/contribution_model.dart`) with JSON serialization for local persistence.
Extended `BookmarkService` to save submitted dialects offline via `SharedPreferences` (`dialora_dialect_contributions`) and automatically record each submission as a completed activity.
Created `ContributeDialectScreen` (`Source-Code/lib/screens/contribute_screen.dart`) with validated fields for dialect name, region, state, language, sample word, meaning, and description/history, plus a **Your Submissions** list below the form.
Added a **Contribute a Dialect** card on `HomeScreen`, updated `widget_test.dart`, and confirmed zero issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-00-05.log` grew to 3,414 bytes during this session.
The latest line records `prompt 15. add a contribution form for users to submit dialects information. push and commit this into my github repositary`, directly matching commit `a852701`.
All keylogger `.log` files remain untracked and excluded from commits.

---

## [ced27fe] - 2026-12-31 12:40:02 IST

- **Progression**: `2c1e72b` --> `4ce57bf` --> `ced27fe`
- **Old Commit Hash**: `2c1e72b`
- **New Commit Hash**: `ced27fe`
- **Timestamp (IST)**: `2026-12-31 12:40:02 IST`
- **Commit Message**: `feat(achievements): add progress tracker for learning achievements`

### Progression Summary
Added `Achievement` and `buildAchievements()` in `Source-Code/lib/models/achievement_models.dart` defining 6 live milestones (First Favorite, Dialect Collector, Phrase Keeper, Active Learner, Dedicated Student, and Polyglot Explorer).
Rendered the **Achievements** progress tracker section on `LearningDashboardScreen` with an unlocked count chip, per-achievement progress bars, and green unlocked badges.
Updated `widget_test.dart` to verify the Achievements section renders on the Learning Dashboard.
Confirmed zero static analysis issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-00-05.log` grew to 3,236 bytes during this session.
The latest line records `prompt 14. create a progress tracker for learning achievements. push and commit this into my github repositary.`, directly matching commit `ced27fe`.
All keylogger `.log` files remain untracked and excluded from commits.

---

## [2c1e72b] - 2026-12-31 12:38:29 IST

- **Progression**: `3faa58a` --> `b8fc089` --> `2c1e72b`
- **Old Commit Hash**: `3faa58a`
- **New Commit Hash**: `2c1e72b`
- **Timestamp (IST)**: `2026-12-31 12:38:29 IST`
- **Commit Message**: `feat(progress): show saved dialects and completed activities`

### Progression Summary
Extended `BookmarkService` (`Source-Code/lib/services/bookmark_service.dart`) with offline `SharedPreferences` persistence for **Completed Activities** (`dialora_completed_activities`, capped at the latest 20 entries).
Wired activity recording into `HomeScreen` (**Learn Today** marked learned), `QuizScreen` (final score), and `MatchingGameScreen` (pairs and attempt count).
Displayed **Completed Activities** alongside **Favorite Dialects** and **Saved Phrases** on `SavedScreen`, and added an **Activities Done** metric plus recent list on `LearningDashboardScreen`.
Added a widget test in `widget_test.dart` verifying completed activities appear in the **Saved** tab, and confirmed zero issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-00-05.log` grew to 3,077 bytes during this session.
The latest line records `prompt 13. show users their saved dialect and completed activities. push and commit this into my github repositary.`, directly matching commit `2c1e72b`.
All keylogger `.log` files remain untracked and excluded from commits.

---

## [3faa58a] - 2026-12-31 12:36:46 IST

- **Progression**: `643aaf2` --> `306ed27` --> `3faa58a`
- **Old Commit Hash**: `643aaf2`
- **New Commit Hash**: `3faa58a`
- **Timestamp (IST)**: `2026-12-31 12:36:46 IST`
- **Commit Message**: `feat(dashboard): add personal learning dashboard`

### Progression Summary
Added `LearningDashboardScreen` (`Source-Code/lib/screens/dashboard_screen.dart`) showing overall saved collection progress, favorite dialects count, saved phrases count, languages, and sample words.
Included a **Progress by Dialect** breakdown with per-dialect phrase progress bars and favorite indicators.
Added quick-launch buttons for **Start Quiz** and **Match Words**, and wired the dashboard icon button into the `HomeScreen` app bar.
Updated `widget_test.dart` to verify opening the Learning Dashboard, and confirmed zero issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-00-05.log` grew to 2,913 bytes during this session.
The latest line records `prompt 12. add a personal learning dashboard. push and commit this into my github repositary.`, directly matching commit `3faa58a`.
All keylogger `.log` files remain untracked and excluded from commits.

---

## [643aaf2] - 2026-12-31 12:35:22 IST

- **Progression**: `f6bd8e7` --> `301b4c1` --> `643aaf2`
- **Old Commit Hash**: `f6bd8e7`
- **New Commit Hash**: `643aaf2`
- **Timestamp (IST)**: `2026-12-31 12:35:22 IST`
- **Commit Message**: `feat(favorites): add favorite button to save interesting dialects`

### Progression Summary
Extended `BookmarkService` (`Source-Code/lib/services/bookmark_service.dart`) with offline `SharedPreferences` persistence for favorite dialects (`dialora_favorite_dialects`).
Added heart **Favorite** buttons (`Icons.favorite` / `Icons.favorite_border`) to `DialectArchiveCard` and the `DialectDetailScreen` app bar.
Updated `SavedScreen` to display a **Favorite Dialects** section above **Saved Phrases**, with one-tap navigation and unfavorite controls.
Added a widget test in `widget_test.dart` verifying favoriting a dialect shows it in the **Saved** tab, and confirmed zero issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-00-05.log` grew to 2,766 bytes during this session.
The latest entry records `prompt 11. create a favorites button to save interesting dialects. push and commit this into my github repositary`, directly matching commit `643aaf2`.
All keylogger `.log` files remain untracked and excluded from commits.

---

## [f6bd8e7] - 2026-12-31 12:33:20 IST

- **Progression**: `3535da6` --> `9ec57b8` --> `f6bd8e7`
- **Old Commit Hash**: `3535da6`
- **New Commit Hash**: `f6bd8e7`
- **Timestamp (IST)**: `2026-12-31 12:33:20 IST`
- **Commit Message**: `feat(game): add word and meaning matching game`

### Progression Summary
Added `MatchingGameScreen` (`Source-Code/lib/screens/matching_game_screen.dart`), an interactive 5-pair matching game built from the 24 curated dialect words and meanings.
Presented side-by-side **Words** and shuffled **Meanings** columns with tap-to-match selection, green lock-in highlights on correct pairs, mismatch feedback, and attempt tracking.
Added a completion card with **Play Again** and **Back to Home** actions, plus a **Word Matching Game** entry card on `HomeScreen`.
Updated `widget_test.dart` to verify launching the matching game, and confirmed zero issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-00-05.log` grew to 2,521 bytes during this session.
The latest lines capture `prompt 10. add a matching game for words and meaning. push and commit this into my github repositary.`, directly matching commit `f6bd8e7`.
All keylogger `.log` files remain untracked and excluded from commits.

---

## [3535da6] - 2026-12-31 12:32:01 IST

- **Progression**: `14c3769` --> `95b47e5` --> `3535da6`
- **Old Commit Hash**: `14c3769`
- **New Commit Hash**: `3535da6`
- **Timestamp (IST)**: `2026-12-31 12:32:01 IST`
- **Commit Message**: `feat(quiz): add dialect word quiz activity`

### Progression Summary
Added `QuizScreen` (`Source-Code/lib/screens/quiz_screen.dart`), a 5-question multiple-choice quiz generated dynamically from all 24 sample dialect words.
Included progress bar, live score badge, compact `AudioPlayButton` for each word, instant green/red answer feedback, and a results summary with **Play Again**.
Added a **Dialect Word Quiz** entry card directly on `HomeScreen` so learners can launch the quiz in one tap.
Added a widget test in `widget_test.dart` verifying navigation to the quiz screen, and confirmed zero issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-00-05.log` grew to 2,403 bytes during this session.
The newest typing covers `prompt 9. add a quiz activity to test users on dialect words. push and commit this into my github repositary`, directly matching commit `3535da6`.
All keylogger `.log` files remain untracked and excluded from commits.

---

## [14c3769] - 2026-12-31 12:30:37 IST

- **Progression**: `2f1ca64` --> `98f6302` --> `14c3769`
- **Old Commit Hash**: `2f1ca64`
- **New Commit Hash**: `14c3769`
- **Timestamp (IST)**: `2026-12-31 12:30:37 IST`
- **Commit Message**: `feat(learn): add Learn Today section with daily dialect lesson`

### Progression Summary
Added `LearnTodayCard` (`Source-Code/lib/widgets/learn_today_card.dart`) showcasing a daily mini-lesson rotating through the six regional dialects by day of the month.
Included the featured expression, phonetic pronunciation, `AudioPlayButton`, English meaning, standard equivalent, and a quick pronunciation tip.
Added a **Mark Learned** completion toggle and a **Full Lesson** button opening `DialectDetailScreen`, integrated directly onto `HomeScreen`.
Updated `widget_test.dart` to verify the Learn Today section and completion toggle, and confirmed zero issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-00-05.log` grew to 2,243 bytes during this session.
Line 7 records typing `prompt 8. create a 'learn today' section with a simple dialect lesson. push and commit this into my github repositary`, directly matching commit `14c3769`.
All keylogger `.log` files remain untracked and excluded from commits.

---

## [2f1ca64] - 2026-12-31 12:28:52 IST

- **Progression**: `db0d458` --> `17f55c1` --> `2f1ca64`
- **Old Commit Hash**: `db0d458`
- **New Commit Hash**: `2f1ca64`
- **Timestamp (IST)**: `2026-12-31 12:28:52 IST`
- **Commit Message**: `feat(audio): add audio playback buttons for dialect examples`

### Progression Summary
Added `AudioPlaybackService` (`Source-Code/lib/services/audio_playback_service.dart`) to manage active playback state with timed offline playback simulation (ready to wire to TTS or bundled audio assets).
Added the reusable `AudioPlayButton` widget (`Source-Code/lib/widgets/audio_play_button.dart`) with both full (`Listen` / `Playing...`) and compact icon variants.
Integrated audio playback buttons onto phrase examples in `PhraseCard` and onto sample words in `DialectDetailScreen`, wiring the shared service through `app.dart`, `HomeScreen`, `ExploreScreen`, `DialectArchiveScreen`, `PhrasesScreen`, and `SavedScreen`.
Added a widget test in `widget_test.dart` verifying playback state toggling and confirmed zero issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-00-05.log` grew to 2,013 bytes during this session.
Line 6 records typing `prompt 7. include an audio playback button for dialect examples. push and commit this into my github repositary.`, matching commit `2f1ca64`.
Line 7 shows the user drafting Prompt 8 for a "Learn Today" section with a simple dialect lesson.
All keylogger `.log` files remain untracked and excluded from commits.

---

## [db0d458] - 2026-12-31 12:26:42 IST

- **Progression**: `7f3f788` --> `0970075` --> `db0d458`
- **Old Commit Hash**: `7f3f788`
- **New Commit Hash**: `db0d458`
- **Timestamp (IST)**: `2026-12-31 12:26:42 IST`
- **Commit Message**: `feat(vocabulary): add sample words and meanings for each dialect`

### Progression Summary
Added the `DialectWord` model (`word`, `pronunciation`, `meaning`, `partOfSpeech`) and a `sampleWords` list to `DialectRegion` in `dialect_models.dart`.
Populated 4 sample words with phonetic pronunciations, parts of speech, and clear meanings for each of the six dialects (24 words total) in `dialect_data.dart`.
Added a **Sample Words & Meanings** card section on `DialectDetailScreen` (`Source-Code/lib/screens/dialect_detail_screen.dart`) above Common Phrases.
Updated `widget_test.dart` to verify the new section renders cleanly, and confirmed zero issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-00-05.log` grew to 1,267 bytes during this session.
Line 5 records typing `prompt 6. add sample words and their meaning for each dialect. push and commit this into my github repositary`, directly matching commit `db0d458`.
All keylogger `.log` files remain untracked and excluded from commits.

---

## [7f3f788] - 2026-12-31 12:24:41 IST

- **Progression**: `83920c5` --> `abae5e4` --> `7f3f788`
- **Old Commit Hash**: `83920c5`
- **New Commit Hash**: `7f3f788`
- **Timestamp (IST)**: `2026-12-31 12:24:41 IST`
- **Commit Message**: `feat(details): add history and pronunciation guide to dialect details page`

### Progression Summary
Added `history` and `pronunciationNotes` fields to `DialectRegion` in `dialect_models.dart` and populated authentic origin notes and pronunciation tips for all six dialects in `dialect_data.dart`.
Enhanced `DialectDetailScreen` (`Source-Code/lib/screens/dialect_detail_screen.dart`) with a **History & Origins** card and a **Pronunciation Guide** card above the phrase list.
Expanded the header chips to display language, state, speaker estimate, and macro-region alongside each dialect's signature word.
Added a widget test in `widget_test.dart` verifying both sections open cleanly, and confirmed zero issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-00-05.log` grew to 1,119 bytes during this session.
Line 4 records typing `prompt 5. create a dialect details page with history and pronunciation. push and commit this into my github repositary.`, matching commit `7f3f788`.
Line 5 shows the user drafting Prompt 6 for sample words and meanings per dialect.
All keylogger `.log` files remain untracked and excluded from commits.

---

## [83920c5] - 2026-12-31 12:22:30 IST

- **Progression**: `fdd3b5a` --> `6fe74ab` --> `83920c5`
- **Old Commit Hash**: `fdd3b5a`
- **New Commit Hash**: `83920c5`
- **Timestamp (IST)**: `2026-12-31 12:22:30 IST`
- **Commit Message**: `feat(filters): add region, state, and language filters to dialect archive`

### Progression Summary
Added `macroRegion` and `state` fields to `DialectRegion` in `dialect_models.dart` and populated them for all six dialects in `dialect_data.dart`.
Converted `DialectArchiveScreen` (`Source-Code/lib/screens/archive_screen.dart`) to a stateful screen with interactive chip filters for **Region**, **State**, and **Language**.
Added live result counts, **Clear** / **Reset filters** actions, and an empty-state card when combined filters return zero matches.
Updated `widget_test.dart` to verify filtering by state and confirmed zero issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-00-05.log` grew to 902 bytes for this session.
Line 4 records typing `prompt 4. add filter for region, state, and language. push and commit this into my github repositary.`, matching commit `83920c5`.
It also shows the user beginning to draft Prompt 5 for a dialect details page with history and pronunciation.
All keylogger `.log` files remain untracked and excluded from commits.

---

## [fdd3b5a] - 2026-12-31 12:20:26 IST

- **Progression**: `91dc0de` --> `ae01f7d` --> `fdd3b5a`
- **Old Commit Hash**: `91dc0de`
- **New Commit Hash**: `fdd3b5a`
- **Timestamp (IST)**: `2026-12-31 12:20:26 IST`
- **Commit Message**: `feat(archive): add dialect archive with name, region, and language cards`

### Progression Summary
Added `DialectArchiveCard` (`Source-Code/lib/widgets/dialect_archive_card.dart`) showing each dialect's name, region, language badge, description preview, phrase count, and speaker estimate.
Added `DialectArchiveScreen` (`Source-Code/lib/screens/archive_screen.dart`) with a responsive grid/list layout displaying all curated dialects.
Wired **Archive** into the bottom navigation bar in `app.dart` (`Home`, `Explore`, `Archive`, `Phrases`, `Saved`) so tapping any archive card opens `DialectDetailScreen`.
Updated `widget_test.dart` to verify the Archive tab and cards, and confirmed zero issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-00-05.log` (536 bytes) is the latest log file on disk.
Line 3 records typing `prompt 3. create a dialect archive with cards showing name, region, and language. push and commit this into my github repositary`, directly matching commit `fdd3b5a`.
All keylogger `.log` files remain untracked and excluded from git commits.

---

## [91dc0de] - 2026-12-31 12:17:21 IST

- **Progression**: `ee007c7` --> `ac3ffe2` --> `91dc0de`
- **Old Commit Hash**: `ee007c7`
- **New Commit Hash**: `91dc0de`
- **Timestamp (IST)**: `2026-12-31 12:17:21 IST`
- **Commit Message**: `feat(home): add home page with dialect search bar`

### Progression Summary
Added a dedicated `HomeScreen` (`Source-Code/lib/screens/home_screen.dart`) as the landing tab in Dialora.
Included a prominent dialect search bar with instant filtering by name, region, language, or phrase, plus a clear button and empty-result state.
Added overview stat cards (dialects, phrases, saved count), a Spotlight Dialect card, and quick-browse chips that open `DialectDetailScreen`.
Updated `app.dart` to use a 4-tab bottom navigation bar (`Home`, `Explore`, `Phrases`, `Saved`), updated `widget_test.dart`, and verified zero issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-00-05.log` (536 bytes) remains the latest log file on disk.
Line 2 explicitly records typing `prompt 2. add a home page with a search bar for dialects . push and commit this into my repositary.`, directly matching commit `91dc0de`.
No newer log file was generated between Prompt 1 and Prompt 2, and all `.log` files remain untracked and excluded from commits.

---

## [ee007c7] - 2026-12-31 12:13:30 IST

- **Progression**: `a95a8d8` --> `ee007c7`
- **Old Commit Hash**: `a95a8d8`
- **New Commit Hash**: `ee007c7`
- **Timestamp (IST)**: `2026-12-31 12:13:30 IST`
- **Commit Message**: `feat(dialora): create simple regional dialect explorer app`

### Progression Summary
Replaced the RainWater Calculator template with the Dialora regional dialect explorer app in `Source-Code/`.
Added dialect models, curated seed data for six regional dialects (Kongu Tamil, Madurai Tamil, Malabar Malayalam, Dakhni, Bhojpuri, and Scots), and a Material 3 light/dark theme.
Built Explore, Dialect Detail, Phrases, and Saved screens with search, language/category filters, and offline-first bookmark persistence via `SharedPreferences`.
Removed unused template screens, updated `pubspec.yaml` and `test/widget_test.dart`, and verified zero issues with `dart analyze lib test`.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-31__12-00-05.log` (536 bytes) is the newest log for this session.
It captures the prompt request to push and commit the Dialora changes to GitHub, matching the scope of `ee007c7`.
It also shows the user drafting upcoming prompts (home search bar, dialect archive cards, and filters) for subsequent commits.
The older `2026-12-31__11-54-24.log` (699 bytes) remains untracked and excluded from the commit.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
