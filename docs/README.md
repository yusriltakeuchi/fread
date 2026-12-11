# fread — Complete Documentation Index

Welcome to the official documentation repository for **fread** — a calm, fast, fully local paywall-free Medium reader. The app is a Flutter mobile client built with **Domain-Driven Design (DDD)**, **BLoC/Cubit (`SafeCubit`)** state management, **Freezed** data models, declarative **AutoRoute** navigation, **GetIt** dependency injection, and the **Fread Reading Telemetry** design system (**dark-theme-only** application chrome).

Structure, architecture, and the dependency baseline strictly follow **`tuner-mobile`**. Data fetching and parsing logic is a **Dart rewrite** of the Python **`freedium`** engine (`client.py`, `models.py`, `devalue.py`, `corpus.py`). That rewrite runs **entirely on the device**: fread has no backend, so the mobile app itself performs every scrape, devalue decode, sitemap scan, and cache write. User-facing feature coverage adopts **`birmehto/Freedium`** (favorites, offline, reader themes, multi-mirror fallback, share intent) remapped onto the DDD/BLoC architecture above.

> **Repository status:** **v1.0.0 released (MIT)** — all **16 screens** (15 leaf + `MainScreen`), pure-Dart parsers, 3-tier cache, Android & iOS share-in (native iOS Share Extension), in-app browser with automatic Medium article interception, `flutter_screenutil` responsive sizing, `flutter_gen` typed assets, flavors (`dev`/`staging`/`prod`), signed Android APKs & iOS `ad-hoc` IPA, CI, Makefile, and full ID/EN localization are in place. `flutter analyze` passes with 0 issues and **142 tests** cover parsing, infrastructure, cubits, and UI.

---

## 📚 Documentation Modules

| Document | Description | Primary Focus |
| :--- | :--- | :--- |
| **[Architecture (ARCHITECTURE.md)](ARCHITECTURE.md)** | DDD architecture, directory structure, data flow, DI, routing, caching | Domain/infrastructure/bloc/presentation layers, parser rewrite, 3-tier cache |
| **[Feature Catalog (FEATURES.md)](FEATURES.md)** | All functional features `FR-001`–`FR-200` | Feed, reader, 3 search modes, corpus, library, reader themes, mirror fallback |
| **[Data Models (DATA_MODELS.md)](DATA_MODELS.md)** | Enums, Freezed entities, persistence schema, file contracts | `ArticleCardEntity`, `ArticleEntity`, `SearchCriteriaEntity`, `MirrorSourceEntity` |
| **[Screen Inventory (SCREEN_INVENTORY.md)](SCREEN_INVENTORY.md)** | AutoRoute registry and per-screen details | 16 screens (15 leaf + `MainScreen` shell with 4 tabs) |
| **[Design System (DESIGN_SYSTEM.md)](DESIGN_SYSTEM.md)** | Color tokens, typography, spacing, components, reader themes | Dark-only chrome, 5 reading surfaces, tri-font + Literata |
| **[Source Integration (API_INTEGRATION.md)](API_INTEGRATION.md)** | Mirror HTML/RSS/sitemap contracts and error mapping | Endpoints, devalue payloads, error table, retry/backoff, mirror catalog |
| **[System Analysis (SYSTEM_ANALYSIS.md)](SYSTEM_ANALYSIS.md)** | Python `freedium` engine + `birmehto/Freedium` app analysis | **Python → Dart rewrite matrix** per method, concurrency, parity |
| **[Parser Specification (PARSER_SPEC.md)](PARSER_SPEC.md)** | Algorithm contracts for the rewrite: pseudocode, step order, test vectors | Devalue, feed/RSS/article, images, splicer, search, corpus, URL |
| **[Environment (ENVIRONMENT.md)](ENVIRONMENT.md)** | `pubspec.yaml` blueprint, flavors, Makefile, platform config | Tuner dependencies + domain additions, share intent, l10n, build |
| **[Implementation Plan (IMPLEMENTATION_PLAN.md)](IMPLEMENTATION_PLAN.md)** | Post-documentation phases, gates, PR order, manual checklist | Bootstrap → parser → data → MVP → search → library → settings → release |
| **[Root README](../README.md)** | Product summary, documentation quick start | Project positioning and phase boundaries |

---

## 🧭 How to Read the Documentation

1. **Product & features** → start with [FEATURES.md](FEATURES.md).
2. **Code structure** → [ARCHITECTURE.md](ARCHITECTURE.md), then [DATA_MODELS.md](DATA_MODELS.md).
3. **How data is fetched** → [API_INTEGRATION.md](API_INTEGRATION.md), [PARSER_SPEC.md](PARSER_SPEC.md), and [SYSTEM_ANALYSIS.md](SYSTEM_ANALYSIS.md).
4. **UI/UX** → [SCREEN_INVENTORY.md](SCREEN_INVENTORY.md) and [DESIGN_SYSTEM.md](DESIGN_SYSTEM.md).
5. **Setup & build** → [ENVIRONMENT.md](ENVIRONMENT.md).

---

## 🔗 External Sources of Truth

| Source | Role in fread |
| :--- | :--- |
| `../freedium/src/freedium/*.py` | Data engine: feed, RSS, article, images, search, corpus |
| `../tuner/tuner-mobile` | Architecture blueprint, DI, BLoC, design system, docs |
| `birmehto/Freedium` (GitHub) | User feature parity: library, offline, themes, mirror fallback, share |
| `https://freedium-mirror.cfd` | Primary scraped mirror (SvelteKit SSR) |
| `https://medium.com/sitemap/sitemap.xml` | Medium URL corpus for search/discovery |

---

## 📌 Non-Negotiable Principles

1. **No backend at all.** Every scrape, parse, rank, and cache operation runs inside the Flutter app; HTTP requests go from the device straight to public mirrors, mirror RSS, and Medium sitemaps. Nothing is proxied through a server fread owns, and the Python `freedium` engine is never deployed — only ported.
2. **No API keys / login.** There is no authentication, account, or cloud sync.
3. **Parsers are first-class citizens.** SvelteKit (`devalue`) payloads are parsed natively in Dart; no WebView is used to read primary content.
4. **Dark-only application chrome.** Light/sepia/OLED themes apply only to the **article reading surface**, never to the whole app.
5. **Offline-first for collections.** Favorites and offline copies remain readable without a network.
6. **One URL, one identity.** Every entry point (paste, share intent, library, mirror resolver) passes through the same normalizer.