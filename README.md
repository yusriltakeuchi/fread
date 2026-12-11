<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="brand/mark-light.svg" />
  <source media="(prefers-color-scheme: light)" srcset="brand/mark.svg" />
  <img alt="fread logo" src="brand/mark.svg" width="84" />
</picture>

# fread

**Read Medium without a paywall — calm, fast, and offline-capable.**

<p>
  <a href="https://github.com/yusriltakeuchi/fread/actions/workflows/ci.yml">
    <img src="https://github.com/yusriltakeuchi/fread/actions/workflows/ci.yml/badge.svg" alt="CI" />
  </a>
  <a href="LICENSE">
    <img src="https://img.shields.io/badge/license-MIT-a3e635?style=flat" alt="License: MIT" />
  </a>
  <img src="https://img.shields.io/badge/Flutter-3.47%2B-02569B?logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-3.12%2B-0175C2?logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/Platform-Android%20%7C%20iOS-1f2937" alt="Platforms: Android & iOS" />
</p>

<p>
  <a href="#features">Features</a> ·
  <a href="#screenshots">Screenshots</a> ·
  <a href="#architecture">Architecture</a> ·
  <a href="#download--install">Download</a> ·
  <a href="#getting-started">Getting Started</a> ·
  <a href="#documentation">Docs</a> ·
  <a href="#license">License</a>
</p>

</div>

---

**fread** is an open-source Flutter reader for Medium articles powered by public Freedium and archive mirrors. Everything runs **100% on-device with no backend** — HTML/devalue parsing, RSS and Medium sitemap handling, search ranking, mirror failover, and offline caching happen directly on your phone.

No accounts. No ads. No tracking.

---

## Features

| Feature | Details |
| :--- | :--- |
| **Unlock any story** | Paste a Medium URL, mirror link, or post slug — or share directly from another app on Android. |
| **5 mirrors + auto fallback** | Freedium, Freedium Web, Freedium backup, Archive.ph, and Archive.is with live health tracking and automatic failover. |
| **Calm native reader** | Clean typography, table of contents, syntax-highlighted code blocks with one-tap copy, full-screen image gallery, and auto-saved reading progress with resume prompt. |
| **In-app browser & smart redirects** | External article links stay inside the app via the built-in browser; clicking any Medium article link (or redirect) automatically converts and opens it in the native reader. |
| **5 reading themes & 4 fonts** | System, Light, Dark, Sepia, and OLED reading surfaces; Sans (Ubuntu), Grotesk (Space Grotesk), Mono (Space Mono), and Serif (Literata); adjustable size (`12–28`), line height, and alignment. |
| **Curated feed** | Browse unlocked articles with Latest, Trending, This Week, and Long Reads filters. |
| **3-mode search & corpus discovery** | Quick (title/excerpt), Deep (full article body), and Corpus (Medium daily sitemap) search, plus latest corpus browsing. |
| **On-device library & offline mode** | Favorites, complete offline copies (local HTML + cached images), reading history, and Markdown/HTML/plain-text export. |
| **Bilingual UI** | Full English and Bahasa Indonesia localization with an in-app language picker (`System`, `Bahasa Indonesia`, `English`). |
| **Truly private** | Zero backend, zero accounts, zero analytics, zero ads — every request goes straight from your device to the public mirror. |

---

## Screenshots

<table>
  <tr>
    <td align="center" width="33%">
      <img src="docs/screenshots/feed.png" width="240" alt="Feed" /><br />
      <sub><b>Home Feed &amp; Filters</b></sub>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/reader.png" width="240" alt="Article Reader" /><br />
      <sub><b>Clean Article Reader</b></sub>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/reader-themes.png" width="240" alt="Reader Themes" /><br />
      <sub><b>5 Reading Themes &amp; Fonts</b></sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="33%">
      <img src="docs/screenshots/search.png" width="240" alt="Search and Corpus" /><br />
      <sub><b>3-Mode Search &amp; Corpus</b></sub>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/library.png" width="240" alt="Library and Offline" /><br />
      <sub><b>Favorites, Offline &amp; History</b></sub>
    </td>
    <td align="center" width="33%">
      <img src="docs/screenshots/settings.png" width="240" alt="Settings and Language" /><br />
      <sub><b>Settings, Mirrors &amp; Language</b></sub>
    </td>
  </tr>
</table>

> To populate or update the table above, place matching PNG captures in [`docs/screenshots/`](docs/screenshots/README.md).

---

## Architecture

```text
Presentation (AutoRoute + ScreenUtil + Widgets)
      ↓
Application (BLoC / SafeCubit + Freezed States)
      ↓
Domain (Entities + Services + Repository Contracts)
      ↓
Infrastructure (Dio Client + On-Device Parsers + Local File/Pref Store)
      ↓
Public Mirrors (HTML / RSS) · Medium Sitemap · Local Storage
```

- **DDD + BLoC** with immutable Freezed models, GetIt DI, AutoRoute navigation, `flutter_screenutil` responsive scaling, and type-safe `flutter_gen` assets.
- **On-device parsing engine**: Dart rewrite of Freedium's devalue, feed, RSS, article, image, search, and sitemap corpus parsers — no proxy server required.
- **Editorial dark chrome**: app chrome stays dark (`#0C0E0C` + `#A3E635`), while the 5 reading themes (System, Light, Dark, Sepia, OLED) apply cleanly to the reading surface.

---

## Download & Install

Pre-built Android APKs are published on [GitHub Releases](https://github.com/yusriltakeuchi/fread/releases):

- **Universal APK** — works on any Android device.
- **Split-per-ABI APKs** — smaller downloads (~20–25 MB) tailored for `arm64-v8a` (modern 64-bit phones), `armeabi-v7a` (older 32-bit devices), and `x86_64` (emulators/Chromebooks).

For iOS, clone the repository and build locally with Xcode via the steps below.

---

## Getting Started

### Prerequisites

- Flutter `3.47+` (stable channel)
- Dart `^3.12.2`
- Android Studio / Xcode for device or simulator builds

### Setup & Run

```bash
# 1. Clone the repository
git clone https://github.com/yusriltakeuchi/fread.git
cd fread

# 2. Install dependencies & generate l10n / Freezed / AutoRoute / FlutterGen files
flutter pub get
flutter gen-l10n
dart run build_runner build

# 3. Run the app (dev flavor)
flutter run --flavor dev -t lib/main_dev.dart
```

### Makefile Shortcuts

```bash
make setup        # Install deps + run l10n and build_runner
make run-dev      # Auto-detect Android (--flavor dev) or iOS and run dev entrypoint
make run-staging  # Run staging entrypoint
make run-prod     # Run prod entrypoint in release mode
make analyze      # Run flutter analyze
make test         # Run full test suite
make test-cov     # Run tests with coverage report
make apk-prod     # Build split-per-ABI release APKs for prod
```

### Runtime Configuration

Override the default mirror host without modifying source code:

```bash
flutter run --dart-define=MIRROR_BASE_URL=https://freedium-mirror.cfd
```

### Verification

```bash
flutter analyze
flutter test --coverage
flutter build apk --release --flavor prod -t lib/main_prod.dart --split-per-abi
```

---

## Documentation

| Document | Contents |
| :--- | :--- |
| [docs/README.md](docs/README.md) | Documentation index & core principles |
| [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) | Layer boundaries, folder structure, DI, routing, caching |
| [docs/FEATURES.md](docs/FEATURES.md) | Feature catalog (`FR-001`–`FR-200`) & acceptance criteria |
| [docs/DATA_MODELS.md](docs/DATA_MODELS.md) | Enums, Freezed entities, local storage schemas |
| [docs/SCREEN_INVENTORY.md](docs/SCREEN_INVENTORY.md) | All 16 screens, routes, arguments, states, and actions |
| [docs/DESIGN_SYSTEM.md](docs/DESIGN_SYSTEM.md) | Color tokens, typography, Storyset illustrations, 5 reading themes |
| [docs/API_INTEGRATION.md](docs/API_INTEGRATION.md) | Mirror/RSS/sitemap endpoints, devalue payloads, error mapping |
| [docs/PARSER_SPEC.md](docs/PARSER_SPEC.md) | On-device parser algorithms & test vectors |
| [docs/SYSTEM_ANALYSIS.md](docs/SYSTEM_ANALYSIS.md) | Upstream engine analysis & rewrite matrix |
| [docs/ENVIRONMENT.md](docs/ENVIRONMENT.md) | Flavors, platform setup, FlutterGen assets, build & CI |
| [docs/IMPLEMENTATION_PLAN.md](docs/IMPLEMENTATION_PLAN.md) | Phases, verification gates, and release checklist |
| [brand/BRAND.md](brand/BRAND.md) | Logo marks, wordmarks, palette, typography, and brand assets |

---

## Out of Scope

- User accounts, sign-in, or cloud sync
- Comments, highlights, annotations, or push notifications
- Text-to-speech, AI summaries, or machine translation
- Non-Medium article platforms
- Saving images directly to the device gallery
- iOS Share Extension (v1 supports Android share-in)

---

## Attribution & Disclaimer

> [!NOTE]
> **Support the authors:** If you can afford it, please consider subscribing to [Medium Membership](https://medium.com/membership) to directly support the writers whose work you enjoy.

- **fread does not host content.** All articles remain the property of their respective authors and Medium.
- Public Freedium and archive mirrors are third-party services not affiliated with this project.
- Corpus URLs are discovered from Medium's public sitemaps.
- Open-source fonts: Space Grotesk, Space Mono, Literata (SIL OFL 1.1) and Ubuntu (Ubuntu Font Licence 1.0).
- Inspired by the open-source `freedium` engine and [`birmehto/Freedium`](https://github.com/birmehto/Freedium).

---

## Author

Built and maintained by **Yusril Rapsanjani** ([@yusriltakeuchi](https://github.com/yusriltakeuchi)).

---

## License

This project is licensed under the **MIT License** — see the [`LICENSE`](LICENSE) file for details.
