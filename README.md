<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="brand/mark-light.svg" />
  <source media="(prefers-color-scheme: light)" srcset="brand/mark.svg" />
  <img alt="fread logo" src="brand/mark.svg" width="88" />
</picture>

# fread

**Read Medium without walls — calm, fast, private, and offline-ready.**

<p>
  <a href="https://github.com/yusriltakeuchi/fread/releases/latest">
    <img src="https://img.shields.io/github/v/release/yusriltakeuchi/fread?color=a3e635&label=release" alt="Latest Release" />
  </a>
  <a href="https://github.com/yusriltakeuchi/fread/actions/workflows/ci.yml">
    <img src="https://github.com/yusriltakeuchi/fread/actions/workflows/ci.yml/badge.svg" alt="CI" />
  </a>
  <a href="LICENSE">
    <img src="https://img.shields.io/badge/license-MIT-a3e635?style=flat" alt="License: MIT" />
  </a>
  <img src="https://img.shields.io/badge/Platform-Android%20%7C%20iOS-1f2937" alt="Platforms: Android & iOS" />
</p>

<p>
  <a href="#why-fread">Why fread?</a> ·
  <a href="#features">Features</a> ·
  <a href="#screenshots">Screenshots</a> ·
  <a href="#download--install">Download</a> ·
  <a href="#developer-resources">Build from Source</a> ·
  <a href="#license">License</a>
</p>

</div>

---

<p align="center">
  <img src="brand/readme-banner.png" alt="fread banner — Read Medium without walls on Android and iOS" width="100%" />
</p>

**fread** is an open-source mobile reader for Medium articles on **Android** and **iOS**. Paste a link, share a story from any app, or browse the live feed — fread fetches the full article through public mirrors and renders it in a quiet, distraction-free native reader.

Unlike web wrappers or server-backed readers, **fread has zero backend**. Parsing, search ranking, mirror failover, and offline storage all run directly on your device.

---

## Why fread?

- **100% On-Device, Zero Backend** — No middleman server, no accounts, no sign-in walls. Requests go straight from your phone to public mirrors.
- **Truly Private** — Zero ads, zero analytics, zero trackers. Your favorites, reading progress, offline copies, and search history never leave your device.
- **Built to Stay Online** — Ships with **5 mirrors** (Freedium & archive sources) with live latency/health tracking and automatic failover whenever one source goes down.
- **Editorial Reading Comfort** — Designed like a quiet reading instrument: dark app chrome (`#0C0E0C` + `#A3E635`), 5 dedicated reading surfaces, 4 curated fonts, syntax-highlighted code blocks, and full-screen image zoom.
- **Seamless Link & Share Flow** — Share Medium links straight into fread from Safari, Chrome, or the Medium app on **both Android and iOS**, and open external links inside the built-in browser with automatic Medium article detection.

---

## Features

| Category | What You Get |
| :--- | :--- |
| **Instant Unlock & Share-In** | Paste any Medium URL, mirror link, or post slug — or tap **Share → Fread** from any app on **Android & iOS** (with optional auto-open). |
| **5 Mirrors + Auto Fallback** | Freedium, Freedium Web, Freedium backup, Archive.ph, and Archive.is with live health diagnostics and automatic switching. |
| **Calm Native Reader** | Clean article layout with table of contents, syntax-highlighted code blocks with one-tap copy, pinch-to-zoom image gallery, and auto-saved reading progress with resume prompt. |
| **In-App Browser + Smart Redirect** | External links inside articles stay in-app via the built-in browser. Tapping any other Medium article link (or shortlink redirect) automatically converts and opens it in a fresh native reader page. |
| **5 Reading Themes & 4 Fonts** | Reading surfaces for **System**, **Light**, **Dark**, **Sepia**, and **OLED**; **Ubuntu** (Sans), **Space Grotesk**, **Space Mono**, and **Literata** (Serif); adjustable font size (`12–28`), line height, and text alignment. |
| **Live Feed & Filters** | Discover unlocked articles with **Latest**, **Trending**, **This Week**, and **Long Reads** filters. |
| **3-Mode Search & Corpus** | **Quick** (instant title/excerpt), **Deep** (full body scan), and **Corpus** (Medium daily sitemap discovery with custom date ranges). |
| **Offline Library & Export** | Save **Favorites**, download complete **Offline copies** (HTML + local images), browse **Reading History**, and export to Markdown, HTML, or plain text. |
| **Bilingual (EN & ID)** | Full English and Bahasa Indonesia localization with an in-app language switcher (`System`, `Bahasa Indonesia`, `English`). |

---

## Screenshots

<table>
  <tr>
    <td align="center" width="33%">
      <img src="docs/screenshots/feed.png" width="240" alt="Home Feed" /><br />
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
      <img src="docs/screenshots/search.png" width="240" alt="3-Mode Search and Corpus" /><br />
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

---

## Download & Install

Grab the latest release from **[GitHub Releases](https://github.com/yusriltakeuchi/fread/releases/latest)**:

| Platform | Package | Recommended For |
| :--- | :--- | :--- |
| **Android (ARM64)** | `fread-v*-android-arm64-v8a.apk` | Most modern 64-bit Android phones (smallest download, ~28 MB) |
| **Android (ARMv7)** | `fread-v*-android-armeabi-v7a.apk` | Older 32-bit Android devices (~26 MB) |
| **Android (x86_64)** | `fread-v*-android-x86_64.apk` | Emulators & Chromebooks (~29 MB) |
| **Android (Universal)** | `fread-v*-android-universal.apk` | All Android devices if you are unsure of your CPU architecture (~72 MB) |
| **iOS** | `fread-v*-ios.ipa` | Direct install / sideloading via AltStore / SideStore / TrollStore, or sign locally via Xcode (~14 MB) |

---

## Developer Resources

<details>
<summary><strong>Building from Source</strong></summary>

### Prerequisites

- Flutter `3.47+` (stable channel)
- Dart `^3.12.2`
- Android Studio and/or Xcode `15+` (for device/simulator builds)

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
make apk-prod      # Build split-per-ABI release APKs for prod
make apk-universal # Build universal release APK for prod
make ipa-prod      # Build ad-hoc release IPA for direct iOS install
make ipa-appstore  # Build App Store Connect release IPA
```

### Runtime Mirror Override

Change the default mirror host without modifying code:

```bash
flutter run --dart-define=MIRROR_BASE_URL=https://freedium-mirror.cfd
```

### Verification & Release Builds

```bash
flutter analyze
flutter test --coverage
flutter build apk --release --flavor prod -t lib/main_prod.dart
flutter build apk --release --flavor prod -t lib/main_prod.dart --split-per-abi
flutter build ipa --release --export-method ad-hoc -t lib/main_prod.dart --dart-define=APP_ENV=prod
```

</details>

<details>
<summary><strong>Architecture &amp; Technical Documentation</strong></summary>

### Architecture at a Glance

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
- **On-device parsing engine**: Dart rewrite of Freedium's devalue, feed, RSS, article, image, search, and sitemap corpus parsers.
- **Native iOS Share Extension**: lightweight Swift extension (`ios/ShareExtension`) sharing via App Groups (`group.id.fread.app`) without bundling FlutterEngine into the extension.

### Documentation Index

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

### Out of Scope

- User accounts, sign-in, or cloud sync
- Comments, highlights, annotations, or push notifications
- Text-to-speech, AI summaries, or machine translation
- Non-Medium article platforms
- Saving images directly to the device gallery

</details>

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
