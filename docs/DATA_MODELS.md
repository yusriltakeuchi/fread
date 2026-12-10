# fread — Domain Data Models

**Version:** 1.0.0  
**Pattern:** Freezed 3 (`freezed_annotation ^3.1.0`) + `json_serializable ^6.9.4`  
**Sources of truth:** `freedium/src/freedium/models.py` & `client.py` (data shapes), `birmehto/Freedium` (library requirements), `tuner-mobile` (conventions)

---

## 1. Model Conventions

- **Domain entities** use `@freezed` and have **no** Flutter/Dio dependencies.
- **From the mirror** (HTML/XML/devalue): entities are built directly by parsers (not `fromJson`), because the payload is not JSON.
- **From local storage**: entities use `fromJson`/`toJson` with `@JsonKey(name: 'snake_case')`.
- Every field that may be absent from the mirror gets a safe default (`''`, `0`, `[]`, `null`).
- Dates are stored as ISO-8601 UTC (`DateTime.toUtc().toIso8601String()`).
- Freezed 3 requires `abstract class` and a private constructor when getters exist:

```dart
@freezed
abstract class ArticleCardEntity with _$ArticleCardEntity {
  const ArticleCardEntity._();

  const factory ArticleCardEntity({
    required String slug,
    required String title,
    required String url,
    @Default('') String excerpt,
    @Default('') String creator,
    @Default('') String collection,
    @Default(0) int readingTime,
    DateTime? publishedAt,
    String? imageUrl,
    String? originalUrl,
    @Default('standard') String cardType,
    @Default(ArticleSource.feed) ArticleSource source,
  }) = _ArticleCardEntity;

  factory ArticleCardEntity.fromJson(Map<String, dynamic> json) =>
      _$ArticleCardEntityFromJson(json);

  String get minutesLabel => readingTime > 0 ? '$readingTime min' : '—';
  bool get isReadable => slug.trim().isNotEmpty && title.trim().isNotEmpty;
}
```

- **Do not** put I/O logic, localized formatting, or `BuildContext` access in entities. Date formatting lives in `core/utils/date_utils.dart`; labels live in widgets/extensions.

---

## 2. Enums (`lib/domain/enums/`)

### `FeedFilter`
Semantics identical to Python `FILTERS` + `FILTER_ALIASES`.

```dart
enum FeedFilter {
  latest('latest'),
  trending('trending'),
  week('week'),
  long('long');

  const FeedFilter(this.wire);
  final String wire;

  static FeedFilter fromWire(String? raw) {
    final value = (raw ?? '').trim().toLowerCase();
    return switch (value) {
      'new' || 'recent' || 'home' || 'latest' => FeedFilter.latest,
      'trend' || 'random' || 'trending' => FeedFilter.trending,
      'this-week' || 'thisweek' || '7d' || 'week' => FeedFilter.week,
      'long-reads' || 'longreads' || 'long_reads' || 'long' => FeedFilter.long,
      _ => FeedFilter.latest,
    };
  }
}
```

### `ArticleSource`

```dart
enum ArticleSource {
  feed,      // items in the home snapshot
  trending,  // randomItems
  rss,       // /rss
  corpus,    // Medium sitemap results
  search,    // search results (not persisted)
  unknown,
}
```

### `SearchMode`

```dart
enum SearchMode { quick, deep, corpus }

enum SearchMatchKind { title, creator, collection, excerpt, slug, body, verified }

enum SearchStatus { idle, running, cancelled, completed, failed }
```

### `ReaderThemeMode`

```dart
enum ReaderThemeMode {
  system, light, dark, sepia, oled;

  static ReaderThemeMode fromName(String? name) =>
      ReaderThemeMode.values.firstWhere(
        (mode) => mode.name == name,
        orElse: () => ReaderThemeMode.system,
      );
}
```

### `ReaderFontFamily`

```dart
enum ReaderFontFamily {
  sans('Ubuntu'),
  grotesk('SpaceGrotesk'),
  mono('SpaceMono'),
  serif('Literata');

  const ReaderFontFamily(this.assetFamily);
  final String assetFamily;

  static ReaderFontFamily fromName(String? name) =>
      ReaderFontFamily.values.firstWhere(
        (font) => font.name == name,
        orElse: () => ReaderFontFamily.sans,
      );
}
```

### `ReaderTextAlign`

```dart
enum ReaderTextAlign { start, justify }
```

### `MirrorStatus` & `MirrorKind`

```dart
enum MirrorStatus { healthy, degraded, down, unknown }
enum MirrorKind { native, web }
```

### `LibraryTab`

```dart
enum LibraryTab { favorites, offline, history }
```

### `SortOrder`

```dart
enum SortOrder { recentlySaved, recentlyPublished, titleAsc, readingTimeDesc }
```

### `ErrorCode` (`lib/core/networks/error_handler.dart`)

```dart
enum ErrorCode {
  networkError,
  networkTimeout,
  rateLimited,
  mirrorUnavailable,
  articleNotFound,
  parseFailed,
  invalidUrl,
  offlineMissing,
  storageFull,
  cacheMiss,
  cancelled,
  shareUnsupported,
  unknown,
}
```

---

## 3. Feed Domain (`lib/domain/entities/feed/`)

### `ArticleCardEntity`
Mirror of Python `ArticleCard` + `source`.

| Field | Type | Default | Mirror origin |
| :--- | :--- | :--- | :--- |
| `slug` | `String` | required | `slug` |
| `title` | `String` | required | `title` (clean text), fallback `(untitled)` |
| `url` | `String` | required | `{base}/{slug}` |
| `excerpt` | `String` | `''` | `excerpt` |
| `creator` | `String` | `''` | `creator` |
| `collection` | `String` | `''` | `collection.name` |
| `readingTime` | `int` | `0` | `readingTime` (parse int) |
| `publishedAt` | `DateTime?` | `null` | `publishedAt` |
| `imageUrl` | `String?` | `null` | `imageUrl` (absolute) |
| `originalUrl` | `String?` | `null` | RSS/mirror redirect |
| `cardType` | `String` | `'standard'` | `cardType` |
| `source` | `ArticleSource` | `feed` | set by the datasource |

Parser rules (port of `card_from_feed`):
- `cardType` `quote` / `stat` → **drop**.
- Empty `slug` → **drop**.
- Empty `title` → `(untitled)`.
- Relative `imageUrl` → absolute against `baseUrl` (`//` → `https:`, `/x` → `{base}/x`).

### `FeedSnapshotEntity`
Mirror of `FeedSnapshot`.

```dart
@freezed
abstract class FeedSnapshotEntity with _$FeedSnapshotEntity {
  const factory FeedSnapshotEntity({
    @Default(<ArticleCardEntity>[]) List<ArticleCardEntity> items,
    @Default(<ArticleCardEntity>[]) List<ArticleCardEntity> randomItems,
    int? unlockedCount,
    required DateTime fetchedAt,
    @Default(false) bool isEmpty,
    String? backendError,
  }) = _FeedSnapshotEntity;
}
```

Domain method (in a repository/service, not the entity): `cardsFor(FeedFilter)` with `latest/trending/week/long` rules + `dedupeBySlug`.

### `FeedViewEntity`
Feed display state after filtering + pagination.

```dart
@freezed
abstract class FeedViewEntity with _$FeedViewEntity {
  const factory FeedViewEntity({
    required FeedFilter filter,
    @Default(<ArticleCardEntity>[]) List<ArticleCardEntity> cards,
    @Default(1) int page,
    @Default(20) int perPage,
    @Default(false) bool hasNext,
    int? unlockedCount,
    DateTime? fetchedAt,
    @Default(false) bool isStale,
  }) = _FeedViewEntity;
}
```

---

## 4. Article Domain (`lib/domain/entities/article/`)

### `ArticleImageEntity`
Mirror of `ArticleImage`.

```dart
@freezed
abstract class ArticleImageEntity with _$ArticleImageEntity {
  const factory ArticleImageEntity({
    required String url,        // src used by markdown
    required String fullUrl,    // data-zoom-src when present
    @Default('') String alt,
    @Default('') String caption,
    @Default('') String anchor, // 180 chars of preceding text
    String? localPath,          // filled when offline
  }) = _ArticleImageEntity;
}
```

### `TocEntryEntity`

```dart
@freezed
abstract class TocEntryEntity with _$TocEntryEntity {
  const factory TocEntryEntity({
    required String id,
    required String label,
    @Default(1) int level,
  }) = _TocEntryEntity;
}
```

### `ArticleEntity`
Mirror of Python `Article` + mirror/offline metadata.

| Field | Type | Default | Notes |
| :--- | :--- | :--- | :--- |
| `slug` | `String` | required | `page_data.slug` → `article.slug` → path |
| `title` | `String` | required | `article.title`, fallback `(untitled)` |
| `subtitle` | `String` | `''` | `article.subtitle` |
| `authors` | `List<String>` | `[]` | names from `article.authors[].name` or strings |
| `readingTime` | `String` | `''` | mirror string (e.g. `"7 min read"`) |
| `publishedAt` | `DateTime?` | `null` | `publishedAt` / `date` |
| `updatedAt` | `DateTime?` | `null` | `updatedAt` |
| `imageUrl` | `String?` | `null` | absolute `postImage` / `image` |
| `isFree` | `bool` | `true` | `isFree` |
| `markdown` | `String` | `''` | already `stripImageHtml`-ed |
| `html` | `String` | `''` | full body HTML |
| `tableOfContents` | `List<TocEntryEntity>` | `[]` | from mirror or heading extraction |
| `images` | `List<ArticleImageEntity>` | `[]` | extraction result |
| `url` | `String` | `''` | original Medium URL |
| `freediumUrl` | `String` | required | `{base}/{path}` |
| `cacheStatus` | `String` | `''` | `eager.cacheStatus` |
| `mirrorId` | `String` | `'freedium'` | the mirror that succeeded |
| `fetchedAt` | `DateTime` | now | parse time |
| `contentHash` | `String` | `''` | sha1(html+markdown) for change detection |

Getters:

```dart
const ArticleEntity._();

String get authorLabel =>
    authors.isEmpty ? 'Unknown author' : authors.join(', ');

bool get hasBody => html.trim().isNotEmpty || markdown.trim().isNotEmpty;
bool get hasToc => tableOfContents.isNotEmpty;
int get imageCount => images.length;
```

Parser rules (port of `_parse_article`):
1. `extract_kit_data` → the `data` entry with `eager` or `slug`.
2. `eager.error` → `ArticleNotFound(message, status)`.
3. `eager.article` → metadata.
4. `eager.markdown` / `eager.html` → fallback to `extract_js_string`.
5. All empty → `ParseError`.
6. `markdown` is `stripImageHtml`-ed before storage.
7. Images are extracted from the **original** HTML, not markdown.

---

## 5. Search & Corpus Domain (`lib/domain/entities/search/`)

### `SearchCriteriaEntity`

```dart
@freezed
abstract class SearchCriteriaEntity with _$SearchCriteriaEntity {
  const factory SearchCriteriaEntity({
    @Default('') String query,
    @Default(SearchMode.quick) SearchMode mode,
    DateTime? since,
    DateTime? until,
    @Default(1) int page,
    @Default(20) int perPage,
    @Default(60) int deepLimit,
    @Default(6) int workers,
    @Default(4000) int corpusMaxResults,
    @Default(15) int hydrateLimit,
    @Default(false) bool verifiedOnly,
  }) = _SearchCriteriaEntity;
}
```

Validation: `mode == corpus` requires a non-empty `query` **except** in discovery mode (`corpusLatest`).

### `CorpusSitemapEntity`

```dart
@freezed
abstract class CorpusSitemapEntity with _$CorpusSitemapEntity {
  const factory CorpusSitemapEntity({
    required String url,
    required DateTime day,
  }) = _CorpusSitemapEntity;

  factory CorpusSitemapEntity.fromJson(Map<String, dynamic> json) =>
      _$CorpusSitemapEntityFromJson(json);
}
```

### `CorpusHitEntity`
Mirror of `CorpusHit`.

```dart
@freezed
abstract class CorpusHitEntity with _$CorpusHitEntity {
  const factory CorpusHitEntity({
    required String url,
    required String slug,
    @Default('') String title,
    DateTime? publishedAt,
    @Default(0) int score,
    @Default(false) bool verified,
    String? author,
    String? imageUrl,
  }) = _CorpusHitEntity;
}
```

### `SearchResultEntity`

```dart
@freezed
abstract class SearchResultEntity with _$SearchResultEntity {
  const factory SearchResultEntity({
    required ArticleCardEntity card,
    @Default(0) int score,
    @Default(SearchMatchKind.title) SearchMatchKind matchKind,
    @Default('') String snippet,
    @Default(false) bool verified,
    @Default(false) bool isPartial,
  }) = _SearchResultEntity;
}
```

### `SearchProgressEntity`

```dart
@freezed
abstract class SearchProgressEntity with _$SearchProgressEntity {
  const factory SearchProgressEntity({
    @Default(0) int done,
    @Default(0) int total,
    @Default(0) int urlsScanned,
    @Default(0) int hits,
    @Default(0) int errors,
    String? currentTitle,
  }) = _SearchProgressEntity;
}
```

---

## 6. Library Domain (`lib/domain/entities/library/`)

### `FavoriteEntity`

```dart
@freezed
abstract class FavoriteEntity with _$FavoriteEntity {
  const factory FavoriteEntity({
    required ArticleCardEntity card,
    required DateTime savedAt,
    @Default(<String>[]) List<String> tags,
    @Default(false) bool hasOffline,
    DateTime? lastOpenedAt,
  }) = _FavoriteEntity;
}
```

Unique key: `card.slug` (not the raw URL, so tracking params do not split favorites).

### `OfflineArticleEntity`

```dart
@freezed
abstract class OfflineArticleEntity with _$OfflineArticleEntity {
  const factory OfflineArticleEntity({
    required String slug,
    required String title,
    required String canonicalUrl,
    required String directory,
    required DateTime savedAt,
    DateTime? updatedAt,
    @Default(0) int imageCount,
    @Default(0) int sizeBytes,
    @Default('freedium') String mirrorId,
    @Default(false) bool partial,
    @Default('') String contentHash,
  }) = _OfflineArticleEntity;
}
```

`partial = true` means at least one image failed to download; the article remains readable.

### `HistoryEntryEntity`

```dart
@freezed
abstract class HistoryEntryEntity with _$HistoryEntryEntity {
  const factory HistoryEntryEntity({
    required String slug,
    required String title,
    required String url,
    required DateTime readAt,
    @Default(0.0) double progress, // 0.0–1.0
    @Default(ArticleSource.unknown) ArticleSource source,
    String? coverUrl,
    String? mirrorId,
  }) = _HistoryEntryEntity;
}
```

Limit: 500 entries; updated by `slug`.

---

## 7. Mirror Domain (`lib/domain/entities/mirror/`)

### `MirrorSourceEntity`
Mirror of birmehto `MirrorSource` + `kind`/`order`.

```dart
@freezed
abstract class MirrorSourceEntity with _$MirrorSourceEntity {
  const factory MirrorSourceEntity({
    required String id,
    required String name,
    required String displayUrl,
    required String urlTemplate,
    @Default(<String>[]) List<String> aliases,
    @Default(MirrorKind.native) MirrorKind kind,
    @Default(0) int order,
  }) = _MirrorSourceEntity;

  factory MirrorSourceEntity.fromJson(Map<String, dynamic> json) =>
      _$MirrorSourceEntityFromJson(json);
}
```

### `MirrorHealthEntity`

```dart
@freezed
abstract class MirrorHealthEntity with _$MirrorHealthEntity {
  const factory MirrorHealthEntity({
    required String mirrorId,
    @Default(MirrorStatus.unknown) MirrorStatus status,
    @Default(0) int consecutiveFailures,
    DateTime? lastSuccessAt,
    DateTime? lastFailureAt,
    int? latencyMs,
    ErrorCode? lastErrorCode,
    String? lastErrorMessage,
  }) = _MirrorHealthEntity;

  factory MirrorHealthEntity.fromJson(Map<String, dynamic> json) =>
      _$MirrorHealthEntityFromJson(json);
}
```

Transition rules (port of `recordSuccess`/`recordFailure`):
- `recordSuccess` → `healthy`, failures `0`.
- `recordFailure` → failures `+1`; `>= 3` → `down`, `1–2` → `degraded`.
- `resetHealth` → `unknown`, failures `0`.

---

## 8. Settings Domain (`lib/domain/entities/settings/`)

### `ReaderPreferencesEntity`
Mirror of birmehto `ReaderSettings` + line-height/align.

```dart
@freezed
abstract class ReaderPreferencesEntity with _$ReaderPreferencesEntity {
  const factory ReaderPreferencesEntity({
    @Default(ReaderThemeMode.system) ReaderThemeMode themeMode,
    @Default(ReaderFontFamily.sans) ReaderFontFamily fontFamily,
    @Default(17.0) double fontSize,
    @Default(1.6) double lineHeight,
    @Default(ReaderTextAlign.start) ReaderTextAlign textAlign,
    @Default(true) bool showProgress,
  }) = _ReaderPreferencesEntity;

  factory ReaderPreferencesEntity.fromJson(Map<String, dynamic> json) =>
      _$ReaderPreferencesEntityFromJson(json);
}
```

Constants (in the entity or `limits.dart`):

```dart
static const double minFontSize = 12;
static const double maxFontSize = 28;
static const double fontSizeStep = 1;
static const int fontSizeDivisions = 16;
static const List<double> lineHeights = [1.4, 1.6, 1.8];
```

Sanitization on `fromJson`: font size is clamped, line-height must be one of the options, enum fallbacks to default.

### `AppSettingsEntity`

```dart
@freezed
abstract class AppSettingsEntity with _$AppSettingsEntity {
  const factory AppSettingsEntity({
    @Default('id') String localeCode,
    String? preferredMirrorId,          // null = Auto
    @Default(true) bool autoFallback,
    @Default(false) bool onboardingDone,
    @Default(true) bool autoOpenSharedUrl,
    @Default(250) int cacheBudgetMb,
    String? lastSharedUrl,
    DateTime? updatedAt,
  }) = _AppSettingsEntity;

  factory AppSettingsEntity.fromJson(Map<String, dynamic> json) =>
      _$AppSettingsEntityFromJson(json);
}
```

---

## 9. Pagination (`lib/domain/models/pagination_entity.dart`)

Mirror of Python `Page`.

```dart
@freezed
abstract class PaginationEntity<T> with _$PaginationEntity<T> {
  const factory PaginationEntity({
    @Default(<T>[]) List<T> items,
    @Default(1) int page,
    @Default(20) int perPage,
    @Default(0) int total,
  }) = _PaginationEntity<T>;

  const PaginationEntity._();

  int get totalPages =>
      perPage <= 0 ? 0 : (total + perPage - 1) ~/ perPage;
  bool get hasNext => page < totalPages;
  bool get hasPrev => page > 1;
  int get startIndex => total == 0 ? 0 : (page - 1) * perPage + 1;
}
```

Note: generic Freezed does not generate `fromJson` automatically; convert manually in repositories.

---

## 10. `Failure` (Core, not an entity)

```dart
class Failure {
  const Failure({
    required this.code,
    required this.message,
    String? displayMessage,
    this.requestId,
    this.statusCode,
  }) : _displayMessage = displayMessage;

  final ErrorCode code;
  final String message;          // technical, for logs
  final String? _displayMessage; // already localized
  final String? requestId;
  final int? statusCode;

  String get displayMessage => _displayMessage ?? message;
}
```

The full mapping is in [API_INTEGRATION.md §5](API_INTEGRATION.md#5-error-mapping).

---

## 11. Persistence Schema

### 11.1 SharedPreferences keys

| Key | Type | Contents |
| :--- | :--- | :--- |
| `fread.settings.v1` | JSON string | `AppSettingsEntity` |
| `fread.reader.v1` | JSON string | `ReaderPreferencesEntity` |
| `fread.favorites.v1` | JSON string (list) | `FavoriteEntity[]` |
| `fread.history.v1` | JSON string (list) | `HistoryEntryEntity[]` |
| `fread.mirrorHealth.v1` | JSON string (map) | `{mirrorId: MirrorHealthEntity}` |
| `fread.searchHistory.v1` | JSON string (list) | `string[]`, max 10 |
| `fread.lastSharedUrl.v1` | string | cold-share dedupe |
| `fread.onboarding.v1` | bool | onboarding complete |
| `fread.migration.v1` | int | schema version for migrations |

Rules:
- Write with `jsonEncode`; read with try/catch → default fallback.
- Do not store `Failure`, `BuildContext`, or non-serializable objects.
- Max prefs payload 1 MB; if favorites exceed it, move card snapshots to `library/favorites.json` (planned v2).

### 11.2 File structure

```
<appSupport>/fread/
├── feed_snapshot.json
├── articles/
│   └── <sha1(canonicalUrl)>/
│       ├── article.json
│       ├── body.html
│       ├── body.md
│       └── images/
│           ├── 001-cover.jpg
│           └── 002-diagram.png
└── library/
    ├── favorites.json      # backup when prefs > 1 MB
    └── history.json
```

```
<cacheDir>/fread/corpus/
├── index.xml
├── meta.json               # {indexFetchedAt, dayFetchedAt:{...}}
└── sitemaps/
    └── medium-2026-12-09.xml
```

### 11.3 `article.json`

```json
{
  "schema": 1,
  "slug": "fludev/post-37b73ebd4430",
  "title": "The Quiet Craft of Reading",
  "subtitle": "Notes on attention",
  "authors": ["Fludev"],
  "reading_time": "7 min read",
  "published_at": "2026-12-01T08:00:00Z",
  "updated_at": null,
  "image_url": "https://cdn-images-1.medium.com/...",
  "is_free": true,
  "markdown": "…",
  "html": "<p>…</p>",
  "table_of_contents": [{"id": "intro", "label": "Intro", "level": 1}],
  "images": [
    {
      "url": "https://cdn-images-1.medium.com/...",
      "full_url": "https://cdn-images-1.medium.com/...",
      "alt": "A desk",
      "caption": "Photo by ...",
      "anchor": "…text before the image…",
      "local_path": "images/001-cover.jpg"
    }
  ],
  "url": "https://medium.com/fludev/post-37b73ebd4430",
  "freedium_url": "https://freedium-mirror.cfd/fludev/post-37b73ebd4430",
  "cache_status": "HIT",
  "mirror_id": "freedium",
  "fetched_at": "2026-12-09T10:00:00Z",
  "content_hash": "sha1…",
  "partial": false
}
```

### 11.4 `feed_snapshot.json`

```json
{
  "schema": 1,
  "fetched_at": "2026-12-09T10:00:00Z",
  "unlocked_count": 41207,
  "is_empty": false,
  "backend_error": null,
  "items": [
    {
      "slug": "…",
      "title": "…",
      "url": "https://freedium-mirror.cfd/…",
      "excerpt": "…",
      "creator": "…",
      "collection": "",
      "reading_time": 7,
      "published_at": "2026-12-08T12:00:00Z",
      "image_url": "…",
      "original_url": "https://medium.com/…",
      "card_type": "standard",
      "source": "feed"
    }
  ],
  "random_items": []
}
```

---

## 12. Python → Dart Mapping

| Python (`models.py` / `corpus.py`) | Dart | Notes |
| :--- | :--- | :--- |
| `ArticleCard` | `ArticleCardEntity` | + `source` enum |
| `FeedSnapshot` | `FeedSnapshotEntity` | + required `fetchedAt` |
| `ArticleImage` | `ArticleImageEntity` | + `localPath` |
| `Article` | `ArticleEntity` | + `mirrorId`, `contentHash` |
| `Page` | `PaginationEntity<T>` | same computation |
| `CorpusHit` | `CorpusHitEntity` | + `verified`, `author`, `imageUrl` |
| `SitemapEntry` | `CorpusSitemapEntity` | `filename` becomes a getter |
| `FILTERS` / `FILTER_ALIASES` | `FeedFilter` | one enum |
| `SearchResult tuple(card, score)` | `SearchResultEntity` | + `matchKind`, `verified` |
| `ReaderSettings` (birmehto) | `ReaderPreferencesEntity` | + line-height/align |
| `MirrorSource` (birmehto) | `MirrorSourceEntity` | + `kind`, `order` |
| `MirrorHealth` (birmehto, in-memory) | `MirrorHealthEntity` | separate health state, persisted |
| `FavoriteArticle` (birmehto) | `FavoriteEntity` | card snapshot |
| `ReaderThemeMode` (birmehto) | `ReaderThemeMode` | same values |

---

## 13. Nullability & Sanitization Rules

| Case | Behavior |
| :--- | :--- |
| `title` null/empty | `(untitled)` |
| `authors` not a list | `[]` |
| `readingTime` not a number | `0` (card) / `''` (article) |
| `publishedAt` invalid | `null` |
| `imageUrl` `data:` | `null` |
| Empty `slug` | card dropped |
| `fontSize` outside 12–28 | clamp |
| Unknown `lineHeight` | `1.6` |
| Unknown `themeMode` | `system` |
| `preferredMirrorId` absent from the catalog | fallback to Auto + log |
| Corrupt prefs JSON | default + delete key after logging |
| `progress` outside 0–1 | clamp |