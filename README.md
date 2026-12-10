# fread

**Read Medium without a paywall — calm, fast, and offline-capable.**

fread is a Flutter mobile client for reading Medium articles through the Freedium mirror. It has **no backend**: scraping, devalue parsing, RSS/sitemap handling, search ranking, and caching all run inside the app on the device. The app asks for no login and shows no ads, and every request goes straight from the phone to the public source.

> **Status: IMPLEMENTED — v1 candidate.** The app is built from the documents in [`docs/`](docs/): `flutter analyze` reports **0 issues**, all **123 tests pass**, flavors (`dev`, `staging`, `prod`) + CI + Makefile are configured, and debug plus split release APKs build.
>
> Measured on 2026-12-10 (excluding generated files): `core/parsing` coverage **87.3%**, `domain` coverage **81.5%**, overall coverage **62.3%**, and split release APKs 20–24.6 MB each. iOS simulator builds depend on the local Xcode/Flutter engine toolchain; see [docs/ENVIRONMENT.md](docs/ENVIRONMENT.md).

---

## Core Capabilities

| Capability | Summary |
| :--- | :--- |
| **Unlock** | Paste a Medium link, a mirror link, a slug, or share from another app. |
| **5 mirrors + fallback** | Freedium, Freedium Web, Freedium backup, Archive.ph, Archive.is — with health tracking. |
| **Feed** | Home snapshot with Latest, Trending, This week, and Long reads filters. |
| **Clean reader** | Full metadata, TOC, images + captions, reading progress, no mirror chrome. |
| **3-mode search** | Quick (title/excerpt), Deep (article body), Corpus (Medium sitemap). |
| **Corpus discovery** | Browse the newest Medium articles from the daily sitemap. |
| **Library** | Favorites, offline copies (HTML + images), and reading history. |
| **5 reading themes** | System, Light, Dark, Sepia, OLED — article surface only. |
| **Reading typography** | Sans, Grotesk, Mono, Serif; size 12–28; line height; alignment. |
| **Sharing** | Android share-in and link share-out. |

---

## Architecture at a Glance

```
Presentation (AutoRoute + Widgets)
      ↓
BLoC / Cubit (SafeCubit + Freezed)
      ↓
Domain (Entities + Repository contracts)
      ↓
Infrastructure (DataSource + Parsers + File Store)
      ↓
Mirror HTML/RSS · Medium Sitemap · Local Storage
```

- **DDD + BLoC** following `tuner-mobile`.
- **Data layer** is a Dart rewrite of the `freedium` Python engine (devalue, feed, RSS, article, images, search, corpus) that **runs on-device** — no server, no proxy, no scraping service.
- **User features** adopt `birmehto/Freedium` (library, offline, themes, mirror health, share) and map them onto the architecture above.
- **App chrome is dark-only**; light/sepia/OLED themes apply only to the reading surface.

---

## Documentation

| Document | Contents |
| :--- | :--- |
| [docs/README.md](docs/README.md) | Index & non-negotiable principles |
| [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) | Layers, directory structure, data flow, DI, routing, caching |
| [docs/FEATURES.md](docs/FEATURES.md) | Feature catalog `FR-001`–`FR-200`, acceptance criteria, parity matrix |
| [docs/DATA_MODELS.md](docs/DATA_MODELS.md) | Enums, Freezed entities, persistence schema, Python → Dart mapping |
| [docs/SCREEN_INVENTORY.md](docs/SCREEN_INVENTORY.md) | 15 screens, routes, arguments, states, actions |
| [docs/DESIGN_SYSTEM.md](docs/DESIGN_SYSTEM.md) | Color tokens, typography, components, 5 reading themes |
| [docs/API_INTEGRATION.md](docs/API_INTEGRATION.md) | Mirror/RSS/sitemap endpoints, devalue payloads, error mapping |
| [docs/SYSTEM_ANALYSIS.md](docs/SYSTEM_ANALYSIS.md) | Python & birmehto analysis, full rewrite matrix |
| [docs/PARSER_SPEC.md](docs/PARSER_SPEC.md) | Pseudocode & test vectors for every rewritten algorithm |
| [docs/ENVIRONMENT.md](docs/ENVIRONMENT.md) | `pubspec.yaml` blueprint, flavors, platform config, build, test |
| [docs/IMPLEMENTATION_PLAN.md](docs/IMPLEMENTATION_PLAN.md) | Implementation phases, gates, PR order, release checklist |
| [brand/BRAND.md](brand/BRAND.md) | Logo mark, wordmark, app icon, favicons, palette, type, mockups |

---

## Out of Scope

- Accounts, login, cloud sync.
- Comments, highlights, annotations, notifications.
- Text-to-speech, AI summaries, translation.
- Non-Medium support.
- Saving images to the device gallery.
- iOS Share Extension (v1 is Android share-in only).

---

## Running

```bash
flutter pub get
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs
flutter run --flavor dev -t lib/main_dev.dart
```

Or use the included `Makefile`:

```bash
make setup
make run-dev
make analyze
make test-cov
make apk-prod
```

Verification:

```bash
flutter analyze
flutter test --coverage
flutter build apk --release --split-per-abi
```

The mirror configuration can be changed without editing code:

```bash
flutter run --dart-define=MIRROR_BASE_URL=https://freedium-mirror.cfd
```

---

## Attribution & Disclaimer

- fread **does not host** content. All articles belong to their authors and Medium.
- The Freedium mirror is a third-party service not affiliated with this project.
- Corpus URLs come from Medium's public sitemap.
- Fonts: Space Grotesk, Ubuntu, Space Mono, Literata (OFL/Apache licenses respectively).
- Inspired by the open-source `freedium` project (Python engine) and `birmehto/Freedium` (Flutter app).

Project license: **TBD**.