# Dialora

> **Explore regional dialects, local expressions, cultural heritage, and pronunciation — all offline-first.**
>
> **Platform:** Android & Web / Desktop (Flutter)  
> **Repository:** [udhayajeethkumar25bscit-max/diolora](https://github.com/udhayajeethkumar25bscit-max/diolora)  
> **Package Name:** `dialora`  
> **Status:** Active Development (`v1.0.0`)

---

## Description

**Dialora** is a cross-platform Flutter application designed to help learners, travelers, and language enthusiasts discover and preserve regional dialects. Instead of treating languages as single uniform standards, Dialora highlights the history, everyday vocabulary, cultural context, geographic roots, and pronunciation quirks that make each dialect unique.

Everything runs **offline-first** with local persistence powered by `SharedPreferences`, real **Text-to-Speech (`flutter_tts`)** pronunciation playback with dialect-aware locales, and a warm cultural Material 3 interface supporting both light and dark modes across mobile and desktop screens.

---

## Key Features

### Navigation & Responsive Design
- **Simple 5-tab navigation:** **Home**, **Explore**, **Learn**, **Favorite**, and **Profile**.
- **Adaptive layout:** Bottom `NavigationBar` on mobile (`< 720px`) and side `NavigationRail` on tablet/desktop (`>= 720px`, extended with **Dialora** branding at `>= 1100px`).
- **Accessibility:** Screen-reader `Semantics` labels, high-contrast focus borders, padded touch targets, and keyboard shortcuts (`Alt+1` through `Alt+5`) for instant tab switching.

### Discovery & Cultural Knowledge
- **Home & Instant Search:** Hero overview, live stats, dialect search bar (by name, region, language, highlight word, or phrase), spotlight dialect, and quick-browse chips.
- **Dialect Archive & Filters:** Responsive card grid displaying **name**, **region**, and **language** with interactive chip filters for **Region**, **State**, and **Language**.
- **Rich Dialect Details:** Each dialect page includes:
  - **Region Map** (offline `CustomPaint` grid map with location pin and coordinates)
  - **History & Origins** narrative
  - **Cultural Context** and highlight tags
  - **Pronunciation Guide** with a beginner-friendly **Simple Symbol Key** (`CAPS` stress, `aa/ee/oo` long vowels, `-` syllable breaks, `kh`, `zh/lh`)
  - **Sample Words & Meanings** (24 curated words across 6 dialects)
  - **Common Phrases** with phonetic pronunciation, standard equivalent, English meaning, example sentence, and bookmarking

### Audio Playback
- Real speech playback powered by **`flutter_tts`** across all audio buttons (**Learn Today**, **Dialect Details**, **Phrase Library**, **Saved/Favorite**, **Quiz**, and **Word Submissions**).
- Dialect-aware BCP-47 locale mapping (`ta-IN`, `ml-IN`, `hi-IN`, `en-GB`, `en-US`) with a clear learning speech rate (`0.45`), stop/cancel controls, and safe fallback handling in headless test environments.

### Interactive Learning & Progress
- **Learn Today:** Daily rotating mini-lesson with audio playback, quick pronunciation tip, and **Mark Learned** tracking.
- **Dialect Word Quiz:** 5-question multiple-choice quiz generated from the 24 curated words with audio hints, instant feedback, score tracking, and replay.
- **Word Matching Game:** Tap-to-match 5-pair game linking dialect words to shuffled meanings with attempt tracking.
- **Learning Dashboard & Achievements:** Live progress overview, per-dialect phrase bars, and 6 unlockable milestones (`First Favorite`, `Dialect Collector`, `Phrase Keeper`, `Active Learner`, `Dedicated Student`, and `Polyglot Explorer`).
- **Favorite & Profile:** View **Favorite Dialects**, **Saved Phrases**, **Learning History**, and workspace shortcuts directly in **Favorite** and **Profile**.

### Community & Feedback
- **Contribute a Dialect:** Validated form for submitting dialect name, region, state, language, sample word, meaning, and history (saved locally via `SharedPreferences`).
- **Submit Word & Audio:** Form for sharing dialect words, pronunciations, meanings, and audio clip references with a simulated voice-sample recorder and playback preview.
- **Feedback & Report Issue:** Flag incorrect meanings, pronunciations, or cultural notes directly from any dialect details page or from **Profile**.

---

## Curated Dialects Included

| Dialect | Language | Region | State | Macro Region | Coordinates | Speakers |
|---|---|---|---|---|---|---|
| **Kongu Tamil** | Tamil | Coimbatore & Erode, India | Tamil Nadu | South India | `11.0168° N, 76.9558° E` | ~10M |
| **Madurai Tamil** | Tamil | Madurai & Southern Tamil Nadu | Tamil Nadu | South India | `9.9252° N, 78.1198° E` | ~8M |
| **Malabar Malayalam** | Malayalam | Kozhikode & Kannur, India | Kerala | South India | `11.2588° N, 75.7804° E` | ~7M |
| **Dakhni** | Urdu / Hindi | Hyderabad & Deccan Plateau | Telangana | Deccan | `17.3850° N, 78.4867° E` | ~15M |
| **Bhojpuri** | Bhojpuri | Eastern UP & Bihar, India | Bihar & UP | North India | `25.5941° N, 85.1376° E` | ~51M |
| **Scots** | English / Scots | Scotland, UK | Scotland | United Kingdom | `55.9533° N, 3.1883° W` | ~1.5M |

---

## Design & Brand Identity

- **Custom Vector Logo (`DialoraLogo`):** A warm terracotta rounded emblem with stylized dialogue arcs forming a **D**, a saffron soundwave accent, and a peacock-teal regional pinpoint.
- **Warm Cultural Palette:**
  - **Terracotta:** `#B84A27` (primary)
  - **Saffron Ochre:** `#C88A2E` (secondary)
  - **Peacock Teal:** `#2D6A6A` (tertiary)
  - **Light Mode:** Parchment (`#FAF3EA`) with Cream Linen cards (`#FFFDF9`)
  - **Dark Mode:** Espresso (`#1A1310`) with Warm Walnut cards (`#261C18`)
- **Typography:** Editorial serif display headings (`Georgia` with `Times New Roman` / `serif` fallbacks) paired with clean Material 3 sans-serif body text.

---

## Technology Used

| Category | Technology |
|---|---|
| **Framework & Language** | Flutter `3.50+`, Dart `3.14+` |
| **UI & Design** | Material 3 (`material_ui`), custom `ThemeData` (light & dark) |
| **Audio / TTS** | `flutter_tts` (`^4.2.5`) |
| **Local Persistence** | `shared_preferences` (`^2.5.3`) |
| **Maps & Brand Graphics** | Flutter `CustomPaint` (zero external API keys required) |
| **Testing & Analysis** | `dart analyze`, `flutter_test` |
| **Version Control** | Git & GitHub (two-commit progression workflow) |

---

## Project Structure

```text
.
├── Source-Code/
│   ├── lib/
│   │   ├── data/
│   │   │   └── dialect_data.dart            # Curated dialects, words, phrases, coordinates
│   │   ├── models/
│   │   │   ├── achievement_models.dart      # Achievement definitions & progress helper
│   │   │   ├── contribution_model.dart      # Dialect submission model
│   │   │   ├── dialect_models.dart          # DialectRegion, DialectWord, DialectPhrase
│   │   │   ├── feedback_report_model.dart   # Issue report model
│   │   │   └── word_contribution_model.dart # Word & audio submission model
│   │   ├── screens/
│   │   │   ├── archive_screen.dart          # Explore tab (grid/list + Region/State/Language filters)
│   │   │   ├── contribute_screen.dart       # Contribute a Dialect form
│   │   │   ├── dashboard_screen.dart        # Personal Learning Dashboard & Achievements
│   │   │   ├── dialect_detail_screen.dart   # Map, history, culture, symbols, words, phrases
│   │   │   ├── explore_screen.dart          # Alternate search/filter view
│   │   │   ├── feedback_screen.dart         # Feedback & reporting form
│   │   │   ├── home_screen.dart             # Landing page with search, Learn Today, shortcuts
│   │   │   ├── learn_screen.dart            # Learn tab hub
│   │   │   ├── matching_game_screen.dart    # Word & meaning matching game
│   │   │   ├── phrases_screen.dart          # Searchable phrase library
│   │   │   ├── profile_screen.dart          # Profile, saved items, learning history, settings
│   │   │   ├── quiz_screen.dart             # 5-question dialect word quiz
│   │   │   ├── region_map_screen.dart       # Interactive offline region map explorer
│   │   │   ├── saved_screen.dart            # Favorite tab (dialects, activities, phrases)
│   │   │   └── submit_word_screen.dart      # Word, meaning & audio submission form
│   │   ├── services/
│   │   │   ├── audio_playback_service.dart  # Real TTS playback + safe fallback
│   │   │   └── bookmark_service.dart        # Offline SharedPreferences persistence
│   │   ├── theme/
│   │   │   └── app_theme.dart               # Warm cultural light & dark Material 3 theme
│   │   ├── widgets/
│   │   │   ├── audio_play_button.dart       # Accessible Listen / Playing button
│   │   │   ├── dialect_archive_card.dart    # Dialect card with favorite toggle & semantics
│   │   │   ├── dialora_logo.dart            # Custom vector brand logo
│   │   │   ├── learn_today_card.dart        # Daily mini-lesson card
│   │   │   ├── phrase_card.dart             # Phrase card with audio & bookmark
│   │   │   ├── pronunciation_symbol_legend.dart # Simple Symbol Key & stress formatter
│   │   │   ├── region_map_widget.dart       # CustomPaint map widget with interactive pins
│   │   │   └── responsive_container.dart    # Max-width wrapper for desktop viewports
│   │   ├── app.dart                         # Adaptive shell & keyboard navigation
│   │   └── main.dart                        # App entry point
│   ├── test/
│   │   └── widget_test.dart                 # Widget tests for navigation, features, audio, a11y
│   ├── android/                             # Android config (TTS_SERVICE query & Dialora label)
│   └── web/                                 # Web manifest & title configured for Dialora
├── apk/                                     # Place compiled release APK/AAB outputs here
├── assets/                                  # Screenshots & optional app icon
├── CHANGELOG.md                             # Commit-by-commit progression history
└── README.md                                # Project documentation
```

---

## Getting Started

### Prerequisites
- Flutter SDK (`3.50+` recommended)
- Dart SDK (`3.14+`)
- Android Studio / Android SDK (for Android builds) or Chrome (for Web preview)

### Run Locally
```bash
git clone https://github.com/udhayajeethkumar25bscit-max/diolora.git
cd diolora/Source-Code
flutter pub get

# Run on Chrome
flutter run -d chrome

# Or run on a connected Android device/emulator
flutter run
```

### Analyze & Test
```bash
cd Source-Code
dart analyze lib test
flutter test
```

### Build Release APK
```bash
cd Source-Code
flutter build apk --release
```
The compiled release APK is output at `Source-Code/build/app/outputs/flutter-apk/app-release.apk`.

---

## Verification Status

| Check | Status |
|---|---|
| `dart analyze lib test` | **PASS** — `No issues found!` |
| Web & Android metadata | **PASS** — Configured as `Dialora` with Android `TTS_SERVICE` query |
| Audio playback (`flutter_tts`) | Integrated with locale hints; test speaker output on a device or Chrome |

---

## Changelog

Every feature milestone is recorded using a two-commit progression workflow.  
See the complete history in [CHANGELOG.md](CHANGELOG.md).
