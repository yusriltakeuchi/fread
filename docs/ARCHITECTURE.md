# fread — Architecture & Technical Design

**Version:** 1.0.0  
**Pattern:** Domain-Driven Design (DDD) + BLoC/Cubit (`SafeCubit`)  
**State Model:** Freezed 3 (`@freezed abstract class`)  
**Navigation:** AutoRoute 11 (`@AutoRouteConfig`)  
**DI:** GetIt 8  
**Data Sources:** Public mirror (`freedium-mirror.cfd`) + RSS + Medium sitemap  
**Baseline:** `tuner-mobile` (structure, layers, conventions) · `freedium` Python (data logic)

---

## 1. Architecture Overview

fread has **no backend, no server tier, and no proxy**. There is no hosted API, no scraping service, and no database outside the device. **All scraping and parsing run inside the Flutter app**, on the user's phone:

- The app talks **directly** to the public mirror, mirror RSS, and Medium's sitemap — the same way a browser would.
- HTML/RSS/XML is fetched by `ApiClient` (Dio), parsed by the pure Dart parsers in `lib/core/parsing/` (devalue, feed, RSS, article, images, sitemap, ranker), and stored locally.
- The Dart parsers are a **port of the Python `freedium` engine**; the Python code is only a behavioral reference. No Python process, container, or endpoint is deployed or called at runtime.
- Consequences: no API keys, no auth, no rate-limit pool to share, no server cost — and no server-side cache. Caching, mirror health, and offline copies all live on-device.
- Everything that would normally be a "backend job" (fetch → parse → normalize → cache → rank) is a **foreground or isolate task on the device**, cancellable and progress-reporting.

Because the client is the engine, the **infrastructure** layer carries the scraping logic: it fetches HTML/RSS/XML from the internet, turns it into domain entities through pure parsers, and stores it locally when needed. The **domain** layer knows nothing about HTTP, HTML, devalue, or the file system.

```
┌──────────────────────────────────────────────────────────────────┐
│                        PRESENTATION                              │
│  Screens · Widgets · AutoRoute · Design System                   │
│  Only talks to Cubits through context.read/watch                 │
└───────────────────────────────┬──────────────────────────────────┘
                                │ events / state
┌───────────────────────────────▼──────────────────────────────────┐
│                           BLOC                                   │
│  FeedCubit · ArticleCubit · SearchCubit · CorpusCubit            │
│  LibraryCubit · ReaderSettingsCubit · MirrorCubit · UnlockCubit  │
│  All extend SafeCubit<State>, Freezed state                      │
└───────────────────────────────┬──────────────────────────────────┘
                                │ Either<Failure, T>
┌───────────────────────────────▼──────────────────────────────────┐
│                          DOMAIN                                  │
│  Entities (Freezed) · Enums · Repository contracts               │
│  Pagination · SearchCriteria · Failure taxonomy (via core)       │
└───────────────────────────────┬──────────────────────────────────┘
                                │ implements
┌───────────────────────────────▼──────────────────────────────────┐
│                       INFRASTRUCTURE                             │
│  RepositoryImpl → DataSource → ApiClient / FileStore             │
│  Pure parsers: devalue · feed · rss · article · sitemap · search │
└───────────────┬───────────────────────────────┬──────────────────┘
                │ Dio (HTTP)                    │ dart:io + path_provider
┌───────────────▼──────────────┐   ┌────────────▼──────────────────┐
│  Mirror / RSS / Sitemap      │   │  App Support & Cache Dir      │
│  freedium-mirror.cfd         │   │  offline articles, corpus,    │
│  medium.com/sitemap/...      │   │  preferences (SharedPreferences)│
└──────────────────────────────┘   └───────────────────────────────┘
```

### Data Flow

```
User action (on device)
  → Screen calls cubit.method()
  → Cubit emits loading
  → RepositoryImpl (domain contract)
  → DataSource: ApiClient.getHtml() / readFile()      # direct HTTP, no proxy
  → Pure parser: String → Entity                      # runs in the app
  → Repository returns Either<Failure, Entity>
  → Cubit fold → emit loaded/error
  → Screen rebuilds from state
```

There is no step in this chain that leaves the device except the HTTP request itself. Nothing is posted to a service, and no remote component ever parses, stores, or ranks an article on fread's behalf.

### Architecture Principles

| Principle | Design Consequence |
| :--- | :--- |
| **The client is the engine** | Scraping, devalue parsing, RSS/sitemap handling, ranking, and caching all execute on-device. There is no server to offload them to. |
| **UI must not parse** | All regex/HTML/devalue logic lives only in `core/parsing/` and `infrastructure/datasource/`. |
| **Domain is I/O free** | Entities have no HTTP `fromJson`; only `fromJson` for local persistence. |
| **One URL normalization source** | `UrlNormalizer` is used by UnlockCubit, ShareIntake, Library, and MirrorResolver. |
| **Parsers are testable without a network** | Parsers accept `String` and return entities/failures; HTML/XML fixtures live in `test/fixtures/`. |
| **Mirror failure is not app failure** | The resolver moves to another mirror, then falls back to an offline copy if present. |
| **Dark-only chrome** | `MaterialApp.router` always uses `AppTheme.dark`; reading themes only change the reader content. |

---

## 2. Constraints & Non-Functional Quality

| Aspect | Target |
| :--- | :--- |
| **Startup** | < 2.5 s to first frame (without waiting for the network). |
| **First feed** | 60 s memory cache, 15-minute disk snapshot, then fetch. |
| **First article** | < 4 s on 4G; devalue payload parsed in < 150 ms. |
| **Deep search** | At most 60 candidates, concurrency 6, cancellable. |
| **Corpus search** | Runs in an isolate, progress per sitemap, at most 4,000 hits before trimming. |
| **Offline** | Favorites + offline copies open fully (HTML, markdown, images). |
| **Cache size** | Default budget 250 MB; can be cleared per category. |
| **Privacy** | No telemetry/analytics; only requests to the mirror & Medium sitemap. |
| **Accessibility** | Every action has a `Semantics` label; reading font size 12–28 sp. |

---

## 3. Layer Responsibilities

### Domain Layer (`lib/domain/`)

- **Entities** (`entities/feed`, `article`, `search`, `library`, `mirror`, `settings`): Freezed, immutable, no Flutter dependency.
- **Enums** (`enums/`): `FeedFilter`, `ArticleSource`, `SearchMode`, `ReaderThemeMode`, `ReaderFontFamily`, `MirrorStatus`, `LibraryTab`, `SortOrder`.
- **Repository contracts** (`repositories/`): `FeedRepository`, `ArticleRepository`, `SearchRepository`, `CorpusRepository`, `LibraryRepository`, `MirrorRepository`, `SettingsRepository`.
- **`SafeCubit<T>`**: cubit base that prevents `emit` after `close()`.
- **`PaginationEntity<T>`**: generic page model.

Rule: **no** `dio`, `dart:io`, `html`, `xml`, or `path_provider` imports in this layer.

### Infrastructure Layer (`lib/infrastructure/`)

- **DataSources** orchestrate I/O:
  - `FeedRemoteDataSource` → `GET /`, `GET /rss`
  - `ArticleRemoteDataSource` → `GET /{path}`, image downloads
  - `SearchRemoteDataSource` → article fetches for deep search
  - `CorpusRemoteDataSource` → sitemap index & daily sitemaps
  - `LibraryLocalDataSource` → favorites, history, offline files
  - `SettingsLocalDataSource` → SharedPreferences
  - `MirrorDataSource` → mirror health probes
- **RepositoryImpl** maps exceptions/`Failure`s and assembles entities.
- **Pure parsers** live in `lib/core/parsing/` and **must** be I/O free.

### Application Layer (`lib/application/` — cubits & states)

Organized into per-feature subfolders matching `lib/domain/entities/`:
- `lib/application/cubits/{article,corpus,feed,library,mirror,search,settings,share,unlock}/`
- `lib/application/states/{app,article,feed,library,search}/`

Every layer (`domain/repositories/`, `infrastructure/datasources/`, `infrastructure/repositories/`, `presentation/screens/`, `presentation/widgets/`) follows the same per-feature subfolder convention. Every cubit:

- Receives repositories via constructor (wired through `lib/injection/injector.dart`).
- Uses a **generation guard** (`_loadGeneration++`) so stale responses do not overwrite new state.
- Checks `isClosed` before emitting (already guaranteed by `SafeCubit`, still checked for side effects).
- Uses Freezed union states (`initial / loading / loaded / error / empty` or domain equivalents).

### Presentation Layer (`lib/presentation/`)

- One folder per screen + `widgets/`.
- Never calls DataSources/Repositories directly.
- Uses the `Fread*` primitive components (see [DESIGN_SYSTEM.md](DESIGN_SYSTEM.md)).
- All UI text goes through `AppLocalizations`.

### Core Layer (`lib/core/`)

| Folder | Contents |
| :--- | :--- |
| `components/` | Official `Fread*` UI primitives |
| `constant/` | `endpoint.dart` (mirror, RSS, sitemap), limit constants |
| `design_system/` | Colors, typography, spacing, radius, shadows, theme, icons |
| `networks/` | `ApiClient` (Dio), `Failure`, `ResultHandler` |
| `parsing/` | Devalue, feed, RSS, article, images, markdown splicer, sitemap, search ranker, URL normalizer |
| `storage/` | `AppPreferences`, `ArticleFileStore`, `CorpusCacheStore`, `LibraryStore` |
| `utils/` | Dates, logging, validation, worker pool, isolates, crypto hash |
| `gen/` | Generated assets (FlutterGen) |

> `l10n/` lives in `lib/l10n/` (following `tuner-mobile`), not inside `core/`.

---

## 4. Directory Structure

```
lib/
├── main_dev.dart                          # dev flavor
├── main_staging.dart                      # staging flavor
├── main_prod.dart                         # production flavor
├── app.dart                               # Stateful FreadApp: OrientationBuilder + ScreenUtilInit + memoized AutoRouter + dark AnnotatedRegion
├── bootstrap.dart                         # Zone, logger, DI, restore share intent
│
├── config/
│   ├── app_config.dart                    # Pure Dart compile-time & runtime constants (no Flutter UI imports)
│   └── env_config.dart                    # MIRROR_BASE_URL, TIMEOUT, CACHE_BUDGET
│
├── gen/
│   └── assets.gen.dart                    # FlutterGen type-safe Assets.* (PNG/SVG/license accessors; never hardcode 'assets/...')
│
├── l10n/
│   ├── app_id.arb                         # Template (Indonesian)
│   ├── app_en.arb                         # English translation
│   └── app_l10n.dart
│
├── core/
│   ├── components/
│   │   ├── components.dart
│   │   ├── appbar/fread_app_bar.dart
│   │   ├── badge/fread_badge.dart          # article source, mirror status, reading time
│   │   ├── button/fread_button.dart
│   │   ├── card/
│   │   │   ├── fread_card.dart
│   │   │   ├── fread_article_card.dart     # cover, title, creator, minutes, date
│   │   │   ├── fread_result_card.dart      # search result + score + match kind
│   │   │   └── fread_summary_strip.dart    # unlocked count, favorite/offline counts
│   │   ├── chip/fread_filter_chip.dart
│   │   ├── feedback/
│   │   │   ├── fread_dialog.dart
│   │   │   ├── fread_empty_state.dart
│   │   │   ├── fread_error_state.dart
│   │   │   ├── fread_loading_state.dart
│   │   │   └── fread_snack_bar.dart
│   │   ├── header/fread_section_header.dart
│   │   ├── input/
│   │   │   ├── fread_search_field.dart
│   │   │   ├── fread_text_field.dart
│   │   │   └── fread_segmented_control.dart  # library tab / search mode
│   │   ├── navigation/fread_navigation_bar.dart
│   │   ├── reader/
│   │   │   ├── fread_reader_surface.dart     # apply reading theme to subtree
│   │   │   ├── fread_reading_progress.dart
│   │   │   └── fread_toc_sheet.dart
│   │   └── sheet/fread_bottom_sheet.dart
│   ├── constant/
│   │   ├── endpoint.dart                  # MirrorCatalog endpoint, RSS, sitemap index
│   │   └── limits.dart                    # per_page, deep_limit, corpus_max, etc.
│   ├── design_system/
│   │   ├── app_colors.dart
│   │   ├── app_setting.dart               # AppSetting & Space helpers (flutter_screenutil facade)
│   │   ├── app_spacing.dart               # AppSpacing, AppRadius, AppDurations, AppShadows (re-exports app_setting.dart)
│   │   ├── app_theme.dart                 # Responsive AppTheme.dark
│   │   ├── app_typography.dart            # Dynamic ScreenUtil-scaled AppTypography getters
│   │   └── reader_palette.dart            # 5 reading surface palettes
│   ├── networks/
│   │   ├── api_client.dart
│   │   ├── error_handler.dart
│   │   └── result_handler.dart
│   ├── parsing/
│   │   ├── devalue_parser.dart            # port of devalue.py
│   │   ├── svelte_payload.dart            # extract_streamed_payload / kit / js object
│   │   ├── feed_parser.dart               # home snapshot + card array fallback
│   │   ├── rss_parser.dart                # RSS 2.0 + dc:creator
│   │   ├── article_parser.dart            # eager payload + metadata
│   │   ├── image_extractor.dart           # <img>/<figcaption>/data-zoom-src
│   │   ├── markdown_image_splicer.dart    # splice images into markdown
│   │   ├── markdown_utils.dart            # strip image html, to plain text
│   │   ├── sitemap_parser.dart            # index & daily loc
│   │   ├── search_ranker.dart             # AND tokens + weights
│   │   ├── slug_utils.dart                # slug_text/title_from_slug/day_from_url
│   │   └── url_normalizer.dart            # normalize + canonicalize + convert
│   ├── storage/
│   │   ├── app_preferences.dart
│   │   ├── article_file_store.dart
│   │   ├── corpus_cache_store.dart
│   │   └── library_store.dart
│   └── utils/
│       ├── date_utils.dart                # "5m ago", "Mar 14", locale-aware
│       ├── log_utils.dart                 # article URL redaction
│       ├── validation_utils.dart
│       ├── worker_pool.dart               # bounded-concurrency Future pool
│       └── hash_utils.dart                # cache key & safe filenames
│
├── domain/
│   ├── cubit/safe_cubit.dart
│   ├── enums/
│   │   ├── feed_filter.dart
│   │   ├── article_source.dart
│   │   ├── search_mode.dart
│   │   ├── reader_theme_mode.dart
│   │   ├── reader_font_family.dart
│   │   ├── mirror_status.dart
│   │   ├── library_tab.dart
│   │   └── sort_order.dart
│   ├── entities/
│   │   ├── feed/article_card_entity.dart
│   │   ├── feed/feed_snapshot_entity.dart
│   │   ├── feed/feed_view_entity.dart
│   │   ├── article/article_entity.dart
│   │   ├── article/article_image_entity.dart
│   │   ├── article/toc_entry_entity.dart
│   │   ├── search/search_criteria_entity.dart
│   │   ├── search/search_result_entity.dart
│   │   ├── search/corpus_hit_entity.dart
│   │   ├── search/corpus_sitemap_entity.dart
│   │   ├── library/favorite_entity.dart
│   │   ├── library/offline_article_entity.dart
│   │   ├── library/history_entry_entity.dart
│   │   ├── mirror/mirror_source_entity.dart
│   │   ├── mirror/mirror_health_entity.dart
│   │   ├── settings/reader_preferences_entity.dart
│   │   └── settings/app_settings_entity.dart
│   ├── models/pagination_entity.dart
│   ├── services/feed_filter_service.dart   # cardsFor(filter), dedupe, pagination
│   └── repositories/
│       ├── feed/feed_repository.dart
│       ├── article/article_repository.dart
│       ├── search/search_repository.dart
│       ├── search/corpus_repository.dart
│       ├── library/library_repository.dart
│       ├── mirror/mirror_repository.dart
│       └── settings/settings_repository.dart
│
├── infrastructure/
│   ├── datasource/
│   │   ├── feed/feed_remote_datasource.dart
│   │   ├── article/article_remote_datasource.dart
│   │   ├── search/search_remote_datasource.dart
│   │   ├── corpus/corpus_remote_datasource.dart
│   │   ├── library/library_local_datasource.dart
│   │   ├── mirror/mirror_datasource.dart
│   │   └── settings/settings_local_datasource.dart
│   └── repositories/
│       ├── feed/feed_repository_impl.dart
│       ├── article/article_repository_impl.dart
│       ├── search/search_repository_impl.dart
│       ├── search/corpus_repository_impl.dart
│       ├── library/library_repository_impl.dart
│       ├── mirror/mirror_repository_impl.dart
│       └── settings/settings_repository_impl.dart
│
├── bloc/
│   ├── feed/feed_cubit.dart + feed_state.dart
│   ├── article/article_cubit.dart + article_state.dart
│   ├── search/search_cubit.dart + search_state.dart
│   ├── corpus/corpus_cubit.dart + corpus_state.dart
│   ├── library/library_cubit.dart + library_state.dart
│   ├── settings/reader_settings_cubit.dart + reader_settings_state.dart
│   ├── settings/app_settings_cubit.dart + app_settings_state.dart
│   ├── mirror/mirror_cubit.dart + mirror_state.dart
│   ├── unlock/unlock_cubit.dart + unlock_state.dart
│   └── share/share_intake_cubit.dart + share_intake_state.dart
│
├── presentation/
│   ├── splash/splash_screen.dart
│   ├── onboarding/onboarding_screen.dart
│   ├── main/main_screen.dart               # AutoTabsScaffold 4 tabs
│   ├── feed/feed_screen.dart + widgets/
│   ├── article/
│   │   ├── article_screen.dart
│   │   ├── image_gallery_screen.dart
│   │   ├── in_app_browser_screen.dart
│   │   └── widgets/                        # body renderer, header, actions, progress
│   ├── search/
│   │   ├── search_screen.dart
│   │   ├── corpus_latest_screen.dart
│   │   └── widgets/
│   ├── library/library_screen.dart + widgets/
│   ├── settings/
│   │   ├── settings_screen.dart
│   │   ├── reader_appearance_screen.dart
│   │   ├── mirror_settings_screen.dart
│   │   ├── storage_settings_screen.dart
│   │   └── about_screen.dart
│   ├── fallback/web_fallback_screen.dart   # last-resort WebView
│   └── common/                             # state wrapper, share sheet
│
├── routing/
│   ├── router.dart
│   └── router.gr.dart
│
├── injection/injector.dart
└── extension/context_extension.dart
```

---

## 5. Dependency Injection (`GetIt`)

Registration order in `lib/injection/injector.dart`:

1. `SharedPreferences` → `AppPreferences`
2. `AppRouter` (singleton)
3. `ApiClient` (lazy singleton, `Dio` + `dio_smart_retry`)
4. `ArticleFileStore`, `CorpusCacheStore`, `LibraryStore` (lazy singletons, need `path_provider`)
5. `MirrorCatalog`/`MirrorResolver` (singleton — health state lives for the process)
6. DataSources (lazy singletons)
7. Repositories: register `RepositoryImpl` as `Repository` (lazy singleton)
8. Cubits are **not** registered globally; they are created via `BlocProvider` in screens. Exceptions: `AppSettingsCubit`, `ReaderSettingsCubit`, `ShareIntakeCubit` (app-scope) are provided in `app.dart`.

Example pattern (same as tuner):

```dart
Future<void> configureDependencies() async {
  final prefs = await SharedPreferences.getInstance();
  inject.registerSingleton<AppPreferences>(AppPreferences(prefs));
  inject.registerLazySingleton<ApiClient>(() => ApiClient());
  inject.registerLazySingleton<FeedRemoteDataSource>(
    () => FeedRemoteDataSource(inject<ApiClient>()),
  );
  inject.registerLazySingleton<FeedRepository>(
    () => FeedRepositoryImpl(
      remote: inject<FeedRemoteDataSource>(),
      fileStore: inject<ArticleFileStore>(),
    ),
  );
}
```

---

## 6. Routing (`AutoRoute`)

- `@AutoRouteConfig(routes: [...])` on `lib/routing/router.dart`.
- `MainScreen` uses `AutoTabsScaffold` with 4 tabs: **Feed**, **Search**, **Library**, **Settings**.
- Every tab wraps `Scaffold` in its own `ScaffoldMessenger` so `FreadSnackBar` does not collide with Hero tags.
- `ArticleScreen` receives `ArticleRouteArgs` (target URL + optional source + offline mode).
- Full route details: [SCREEN_INVENTORY.md](SCREEN_INVENTORY.md).

---

## 7. State Management & Concurrency

### SafeCubit

All cubits extend `SafeCubit<State>`:

```dart
abstract class SafeCubit<T> extends Cubit<T> {
  SafeCubit(super.initialState);
  bool _closed = false;
  @override
  void emit(T state) { if (!_closed) super.emit(state); }
  @override
  Future<void> close() { _closed = true; return super.close(); }
}
```

### Generation Guard

Mandatory pattern for async operations that can be triggered repeatedly:

```dart
final gen = ++_loadGeneration;
emit(const FeedState.loading());
final result = await _repository.loadFeed(refresh: refresh);
if (isClosed || gen != _loadGeneration) return;
result.fold(...);
```

### Cancellation

- **Deep search** & **corpus search** keep a `CancelableOperation`/`_cancelled` flag; the cancel button bumps the generation and stops the loop between batches.
- **Worker pool** (`core/utils/worker_pool.dart`) bounds concurrency (default 6) without `ThreadPoolExecutor`.

### Isolates

CPU-bound operations over large data run via `Isolate.run`:

| Operation | Reason |
| :--- | :--- |
| `devalue_parser` on HTML > 300 KB | Avoid jank on long articles |
| Corpus scan per sitemap batch | Regex over millions of URLs blocks the UI |
| `markdown_image_splicer` for articles > 100 KB | Normalization + anchor search |

Isolate results must be primitive data/`Map`s, then `fromJson`-ed into entities on the main isolate.

### Backpressure

- Feed: `ScrollController` triggers `loadMore()` only when `hasNext && !isLoadingMore`.
- Deep search: progress `(done, total, title)` emitted at most 10×/second (throttled).
- Corpus: progress `(daysDone, daysTotal, urlsScanned, hits, errors)` emitted per sitemap.

---

## 8. Caching & Storage (3 Tiers)

| Tier | Location | TTL / Rule | Contents |
| :--- | :--- | :--- | :--- |
| **Memory** | Cubit/Repository | Feed 60 s; article LRU 128 entries; RSS 120 s | Hot snapshots & articles |
| **Disk snapshot** | App Support | Feed 15 minutes; articles forever until deleted | `feed_snapshot.json`, articles |
| **Corpus** | Cache Dir | Index 12 hours; today's sitemap 6 hours; historical immutable (>2 days) | `index.xml`, `sitemaps/*.xml` |
| **Preferences** | SharedPreferences | Permanent | settings, favorites, history, health |

File structure:

```
<appSupport>/fread/
├── feed_snapshot.json
├── articles/<slug>/
│   ├── article.json          # metadata + markdown + images
│   ├── body.html             # original HTML for offline rendering
│   ├── body.md               # markdown with spliced images
│   └── images/<idx>-<name>.<ext>
└── corpus/                   # actually in cacheDir
    ├── index.xml
    └── sitemaps/medium-YYYY-MM-DD.xml
```

Rules:
- **Atomic write**: write to `.tmp` then `rename`.
- **Cache key**: `sha1(canonicalUrl)` for folder names (avoids collisions/illegal slugs).
- **Eviction**: LRU by `lastOpenedAt`, triggered when total > budget (default 250 MB) or manually in `StorageSettingsScreen`.
- **Favorites** are never automatically evicted; non-favorite offline copies may be.

---

## 9. Error Handling Contract

All repositories return `Either<Failure, T>` (dartz). `Failure` has `code`, `message`, `displayMessage`, `requestId?`, `statusCode?`.

| Internal exception | `Failure.code` | UX |
| :--- | :--- | :--- |
| `DioException.connectionTimeout` | `NETWORK_TIMEOUT` | "Slow connection. Try again." + retry |
| `DioException.connectionError` | `NETWORK_ERROR` | "Cannot reach the mirror." + switch mirror |
| HTTP 429 | `RATE_LIMITED` | "The mirror is limiting requests. Wait a moment." |
| HTTP 5xx | `MIRROR_UNAVAILABLE` | Automatic mirror fallback |
| HTTP 404 | `ARTICLE_NOT_FOUND` | "Article unavailable on this mirror." + open original |
| Missing payload | `PARSE_FAILED` | "The page structure changed." + WebView fallback |
| Invalid URL | `INVALID_URL` | Inline validation, no request |
| Missing file | `OFFLINE_MISSING` | Offer re-download |
| Disk full | `STORAGE_FULL` | Point to storage management |
| Cancelled | `CANCELLED` | Idle state, no error snackbar |

Rule: **never** show raw exception messages; always show the localized `failure.displayMessage`.

---

## 10. Code Generation

Any change to `@freezed`, `@JsonSerializable`, `@AutoRouteConfig`, `@RoutePage`, or assets requires:

```bash
dart run build_runner build --delete-conflicting-outputs
```

Freezed 3 convention (same as tuner):

```dart
part 'feed_state.dart';
part 'feed_cubit.freezed.dart';

@freezed
abstract class FeedState with _$FeedState {
  const factory FeedState.initial() = _FeedInitial;
  const factory FeedState.loading() = _FeedLoading;
  const factory FeedState.loaded({...}) = _FeedLoaded;
  const factory FeedState.error(String message, {String? requestId}) = _FeedError;
}
```

`build.yaml` must set `explicit_to_json: true` for persisted entities.

---

## 11. Testing Strategy

| Level | Coverage | Tool |
| :--- | :--- | :--- |
| **Parser unit** | Devalue, feed, RSS, article, images, splicer, sitemap, ranker, URL | `flutter_test` + fixtures from `freedium/tests/fixtures` |
| **Datasource** | Dio `MockAdapter`/`mocktail`, error mapping | `mocktail` |
| **Cubit** | State transitions, generation guard, cancel | `bloc_test` (following tuner) |
| **Repository** | Cache hit/miss, offline fallback | `mocktail` + fake file store |
| **Golden** | Article cards, reader surface across 5 themes | `golden_toolkit`/`flutter_test` |
| **Integration** | Unlock → read → favorite → offline → open offline | `integration_test` + stub server |

Fixtures must be copied from Python to keep parity measurable:

- `home.html`, `article.html`, `rss.xml`, `sitemap_index.xml`, `sitemap_day.xml`
- Test devalue with escape strings, unicode surrogates, `void 0`, nested arrays/objects.

Initial target: **≥ 120 parser unit tests** (Python has 344 tests as the behavioral reference).

---

## 12. Traceability

| Decision | Source |
| :--- | :--- |
| Layers & folders | `tuner-mobile/lib/**`, `docs/ARCHITECTURE.md` |
| State names & cubit patterns | `tuner-mobile/lib/bloc/**` |
| `Failure`/`Either` | `tuner-mobile/lib/core/networks/*` |
| Feed/article/search/corpus logic | `freedium/src/freedium/*.py` |
| Library/offline/theme/share features | `birmehto/Freedium/lib/**` |
| Dark-only visual contract | `tuner-mobile/docs/DESIGN_SYSTEM.md` |

For the detailed Python → Dart method mapping, see [SYSTEM_ANALYSIS.md](SYSTEM_ANALYSIS.md).