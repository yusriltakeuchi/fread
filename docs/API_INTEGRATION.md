# fread — API & Data Source Integration Reference

**Version:** 1.0.0  
**Sources:** Freedium mirror (SvelteKit SSR HTML) · mirror RSS · Medium sitemap  
**None of:** own REST API, API keys, authentication, server database  
**Execution model:** every request is issued **by the Flutter app directly**, and every payload is parsed **on-device**

---

## 1. Integration Principles

fread **has no backend**. Scraping, parsing, normalization, ranking, and caching are performed by the app itself, in Dart, on the user's device. There is no service to proxy a request, no server-side scraper, and no remote endpoint that fread owns.

That means:

- The app is the HTTP client **and** the scraping engine at once.
- A "request" is `Dio` → public mirror/Medium, executed in the app process.
- A "parser" is a pure Dart function over the response body, executed in the app (or an isolate).
- A "cache" is in-memory, `SharedPreferences`, or a file on the device — never a remote store.
- The Python `freedium` project is a **behavioral reference only**; it is never deployed, proxied, or invoked at runtime.

fread does not call a JSON API either. It reads **public server-rendered pages** and extracts serialized JavaScript payloads, client-side. The integration contract therefore consists of:

1. **Endpoints & headers** used.
2. **Payload shapes** to parse (devalue/SvelteKit, RSS XML, sitemap XML).
3. **URL normalization rules.**
4. **Error mapping & retry.**
5. **Repository contracts** exposed to the domain layer.

Mirror markup changes are the **primary risk**. Every parser must have layered fallbacks and fixture tests.

---

## 2. `ApiClient` Configuration

```dart
class ApiClient {
  ApiClient({Dio? dio, String? baseUrl})
      : _dio = dio ?? Dio(BaseOptions(
          baseUrl: baseUrl ?? Endpoint.mirrorBase,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 30),
          sendTimeout: const Duration(seconds: 10),
          followRedirects: true,
          maxRedirects: 5,
          responseType: ResponseType.plain,
          validateStatus: (status) => status != null && status < 500,
          headers: {
            'User-Agent': Endpoint.userAgent,
            'Accept': 'text/html,application/xhtml+xml,'
                'application/xml;q=0.9,*/*;q=0.8',
            'Accept-Language': 'en-US,en;q=0.9',
            'Cache-Control': 'no-cache',
          },
        )) {
    _dio.interceptors.add(RetryInterceptor(
      dio: _dio,
      retries: 2,
      retryDelays: const [
        Duration(milliseconds: 700),
        Duration(milliseconds: 1400),
      ],
      retryEvaluator: (error) {
        final status = error.response?.statusCode ?? 0;
        if (status == 429) return false;      // rate limit: do not spam
        if (status >= 500) return true;
        return error.type == DioExceptionType.connectionTimeout ||
            error.type == DioExceptionType.connectionError;
      },
    ));
  }
}
```

**Rules:**
- `responseType: plain` so HTML/XML is not decoded as JSON.
- `validateStatus: (s) => s != null && s < 500` so 4xx can be mapped instead of thrown as generic `DioException`s.
- Redirects are followed (archive.* often redirects across domains).
- Longer timeout for corpus (60 s) because sitemap files are large.

### Constants (`lib/core/constant/endpoint.dart`)

```dart
abstract final class Endpoint {
  static const String defaultMirrorBase = 'https://freedium-mirror.cfd';
  static const String mirrorBase = String.fromEnvironment(
    'MIRROR_BASE_URL',
    defaultValue: defaultMirrorBase,
  );

  static const String rssPath = '/rss';
  static const String mediumSitemapIndex =
      'https://medium.com/sitemap/sitemap.xml';

  static const String userAgent =
      'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) '
      'AppleWebKit/537.36 (KHTML, like Gecko) '
      'Chrome/126.0 Safari/537.36';

  static const int feedPerPage = 20;
  static const int deepLimit = 60;
  static const int deepWorkers = 6;
  static const int corpusMaxResults = 4000;
  static const int corpusHydrateLimit = 15;
  static const int corpusWorkers = 4;
  static const int imageWorkers = 6;
}
```

---

## 3. Endpoint Map

| # | Need | Method | URL | Content-Type | Parser | Entity | Cache |
| :-: | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | Home feed | GET | `{mirrorBase}/` | `text/html` | `FeedParser` | `FeedSnapshotEntity` | memory 60 s + disk 15 m |
| 2 | RSS | GET | `{mirrorBase}/rss` | `application/rss+xml` / `text/xml` | `RssParser` | `List<ArticleCardEntity>` | memory 120 s |
| 3 | Article | GET | `{mirrorBase}/{path}` | `text/html` | `ArticleParser` | `ArticleEntity` | memory LRU 128 + disk |
| 4 | Images | GET | Absolute image URL | `image/*` | — | file | article disk |
| 5 | Sitemap index | GET | `https://medium.com/sitemap/sitemap.xml` | `application/xml` | `SitemapParser.index` | `List<CorpusSitemapEntity>` | disk 12 h |
| 6 | Daily sitemap | GET | URL from index | `application/xml` | `SitemapParser.day` | `List<String>` | disk 6 h / immutable |
| 7 | Mirror probe | GET | `{mirrorBase}/` | `text/html` | — (status + latency) | `MirrorHealthEntity` | session |

There is no search endpoint on the mirror. Search is performed **locally** over already-fetched data.

---

## 4. Payload Contracts

### 4.1 Home Feed (SvelteKit `devalue`)

The home HTML contains a streamed payload:

```html
<script>
  __sveltekit_abc.resolve(2, () => [
    {
      "items": [ { "slug": "…", "title": "…", "readingTime": 7, "publishedAt": "…" } ],
      "randomItems": [ … ],
      "isFeedEmpty": false,
      "backendError": null
    }
  ]);
</script>
```

**Extraction (port of `extract_streamed_payload`):**

1. Find all `resolve(\d+, () =>` markers (regex `_RESOLVE_MARKER`).
2. Parse the JS literal starting after the marker.
3. Take the first result that is a `List` and contains a `Map` element with an `items` key.
4. On failure → fallback: find `items: [` and parse the array (port of `_extract_card_arrays`).

**Fields used:**

| Field | Type | Notes |
| :--- | :--- | :--- |
| `items` | `List<Map>` | feed cards |
| `randomItems` | `List<Map>` | trending |
| `isFeedEmpty` | `bool?` | explicit empty status |
| `backendError` | `String?` | mirror backend error |
| `slug` | `String` | required; empty → drop |
| `cardType` | `String` | `quote`/`stat` → drop |
| `title` | `String` | fallback `(untitled)` |
| `excerpt` | `String` | — |
| `creator` | `String` | — |
| `collection` | `Map?` | take `.name` |
| `readingTime` | `int`/`String` | safe `parseInt` |
| `publishedAt` | ISO string | parse as UTC |
| `imageUrl` | `String?` | relative → absolute |

**`unlockedCount`** is taken separately from the HTML: regex `unlockedCount\s*:\s*(\d+)`.

**Failure rules:**
- Payload not found **and** `isFeedEmpty != true` → `ParseFailure("home page did not contain cards")`.
- `isFeedEmpty == true` → valid snapshot with `isEmpty = true`, not an error.
- `backendError` → valid snapshot + error banner; the previous feed is still shown if present.

### 4.2 RSS

```xml
<rss version="2.0" xmlns:dc="http://purl.org/dc/elements/1.1/">
  <channel>
    <item>
      <title>…</title>
      <link>https://freedium-mirror.cfd/pub/slug</link>
      <guid>pub/slug</guid>
      <description>…</description>
      <dc:creator>Author</dc:creator>
      <pubDate>Mon, 08 Dec 2026 12:00:00 GMT</pubDate>
    </item>
  </channel>
</rss>
```

**Rules (port of `_parse_rss`):**
- Iterate all `<item>` elements.
- Empty `link` → drop.
- `slug = guid` or the last segment of `link`.
- `creator = dc:creator` → fallback `author`.
- `pubDate` parsed as RFC-822 → fallback ISO → `null`.
- `originalUrl` set when `link` starts with `{mirrorBase}/`.
- `source = rss`, `cardType = standard`, `readingTime = 0`.
- Dedupe by slug.

RSS is used **only** to enrich search candidates; an RSS failure must not fail the feed.

### 4.3 Article

The article HTML contains:

```html
<script>
  kit.start(app, element, {
    data: [
      {
        "type": "data",
        "data": {
          "slug": "pub/slug",
          "originalUrl": "https://medium.com/…",
          "eager": {
            "article": {
              "title": "…",
              "subtitle": "…",
              "authors": [{ "name": "…" }],
              "readingTime": "7 min read",
              "publishedAt": "2026-12-01T08:00:00Z",
              "updatedAt": null,
              "postImage": "https://…",
              "isFree": true,
              "tableOfContents": [{ "id": "intro", "label": "Intro", "level": 2 }],
              "url": "https://medium.com/…",
              "slug": "pub/slug"
            },
            "markdown": "# Title\n\n…",
            "html": "<p>…</p>",
            "cacheStatus": "HIT",
            "error": null
          }
        }
      }
    ]
  });
</script>
```

**Extraction order (port of `_parse_article`):**

1. `extractKitData(html)` → find `kit.start(app, element, {` then `data: [` → parse the array.
2. Select the `Map` entry whose `data` is a `Map` and has `eager` or `slug`.
3. `eager.error` → `ArticleNotFound(message, status)`.
4. `eager.article` → metadata.
5. `eager.markdown` / `eager.html`; fallback `extractJsObject(html, 'article')`, `extractJsString(html, 'markdown'|'html')`.
6. If `article`, `markdown`, and `html` are all empty → `ParseFailure`.

**Field rules:**
- `originalUrl = pageData.originalUrl ?? article.url ?? (path.startsWith('https://') ? "https://$path" : '')`.
- `slug = pageData.slug ?? article.slug ?? path`.
- `authors`: list of `Map{name}` or `String`; empty → `[]`.
- `publishedAt`: `publishedAt` → fallback `date`; `updatedAt` is separate.
- `imageUrl`: `postImage` → fallback `image`; relative → absolute.
- `markdown`: **must** run `stripImageHtml` before storage.
- `images`: extracted from the **raw** `html`.
- `cacheStatus`: `eager.cacheStatus` (`HIT`/`MISS`), telemetry only.

### 4.4 Medium Sitemap

Index:

```xml
<sitemapindex>
  <sitemap><loc>https://medium.com/sitemap/posts/2026/12/09/posts-2026-12-09.xml</loc></sitemap>
</sitemapindex>
```

Rules:
- Only URLs containing `/posts/`.
- `day` is taken from the `YYYY/MM/DD` path or `posts-YYYY-MM-DD`.
- Sort ascending by day.
- Entries without a valid date → drop.

Daily sitemap:

```xml
<urlset>
  <url><loc>https://medium.com/@user/title-abc123</loc></url>
</urlset>
```

- Take all `<loc>` values.
- `slug_text` = path without `/` + `-`/`_` → spaces.
- `title_from_slug` = last segment, strip the ID hash (trailing hex ≥ 6), replace `-` → spaces, title case.
- `day` = the sitemap date.

---

## 5. Error Mapping

| Condition | Internal exception | `Failure.code` | `displayMessage` (ID) | Retry? | UI action |
| :--- | :--- | :--- | :--- | :-: | :--- |
| Connection timeout | `DioExceptionType.connectionTimeout` | `NETWORK_TIMEOUT` | "The connection took too long. Try again." | ✓ | Retry |
| Connection failed | `connectionError` | `NETWORK_ERROR` | "Cannot reach the mirror." | ✓ | Retry / switch mirror |
| HTTP 429 | `RateLimitException` | `RATE_LIMITED` | "The mirror is limiting requests." | ✗ | 15 s countdown |
| HTTP 5xx | `MirrorUnavailableException` | `MIRROR_UNAVAILABLE` | "The mirror is having problems." | ✓ (2×) | Fallback |
| HTTP 404 | `ArticleNotFound` | `ARTICLE_NOT_FOUND` | "Article not found on this mirror." | ✗ | Open original/WebView |
| HTTP 401/403 | `AccessDeniedException` | `MIRROR_UNAVAILABLE` | "The mirror rejected the request." | ✗ | Switch mirror |
| Content-type not HTML/XML | `ParseException` | `PARSE_FAILED` | "The page could not be read." | ✗ | WebView |
| Empty article payload | `ParseException` | `PARSE_FAILED` | "The page structure changed." | ✗ | WebView / another mirror |
| Total devalue failure | `DevalueException` | `PARSE_FAILED` | "The mirror's data format changed." | ✗ | Report |
| Invalid URL | `InvalidTargetException` | `INVALID_URL` | case-specific message | ✗ | Inline validation |
| Offline file missing | `OfflineMissingException` | `OFFLINE_MISSING` | "Offline copy not found." | ✗ | Re-download |
| Disk full | `FileSystemException` | `STORAGE_FULL` | "Storage is full." | ✗ | Manage storage |
| User cancelled | `CancelledException` | `CANCELLED` | — | ✗ | Return to idle |

**Retry rules:** only for timeouts, connection errors, and 5xx; at most 2 retries with 700 ms → 1,400 ms backoff. 429 is **not** auto-retried.

**Message rules:** `Failure.message` = technical (log); `displayMessage` = mapped ARB key. Never show the raw `message`.

---

## 6. Mirror Catalog & Resolver

```dart
class MirrorResolver {
  MirrorResolver({List<MirrorSourceEntity>? sources, AppPreferences? prefs})
      : _sources = sources ?? MirrorCatalog.defaults();

  String? _preferredId;
  String? _lastOriginalUrl;
  String? _lastSourceId;
  bool autoFallback = true;

  String? resolve(String originalUrl);            // first available mirror
  String? nextFallback({Set<String> attempted});  // next mirror
  void reportSuccess([String? id]);
  void reportFailure([String? id]);
  void setPreferred(String? id);
  List<MirrorHealthEntity> get health;
}
```

Rules:
- `candidates` = the selected mirror first, then catalog order (no `sort`, to stay stable).
- `firstWhere(available, orElse: first)` → there is always a destination.
- `nextFallback` skips `attempted`; if all are unhealthy → reset health once.
- `nextFallback` returns `null` when the next candidate equals the current mirror (single-mirror catalog).
- Native parsing only when `kind == native`; `kind == web` → `WebFallbackScreen`.
- The default catalog lives in `lib/core/constant/endpoint.dart` (see [FEATURES.md §4](FEATURES.md#4-fr-020-mirror-resolution--health-fallback)).

---

## 7. Repository Contracts (Domain)

```dart
abstract interface class FeedRepository {
  Future<Either<Failure, FeedSnapshotEntity>> fetchSnapshot({bool refresh = false});
  Future<Either<Failure, FeedViewEntity>> loadView({
    required FeedFilter filter,
    bool refresh = false,
  });
  Future<Either<Failure, FeedSnapshotEntity>> readCachedSnapshot();
}

abstract interface class ArticleRepository {
  Future<Either<Failure, ArticleEntity>> fetch({
    required String target,
    bool refresh = false,
    String? mirrorId,
  });
  Future<Either<Failure, ArticleEntity?>> readOffline(String target);
  Future<Either<Failure, OfflineDownloadResult>> downloadOffline({
    required ArticleEntity article,
    void Function(OfflineProgress) onProgress,
    CancellationToken? cancel,
  });
  Future<Either<Failure, Unit>> deleteOffline(String slug);
}

abstract interface class SearchRepository {
  Future<Either<Failure, List<SearchResultEntity>>> quick(
    SearchCriteriaEntity criteria,
  );
  Future<Either<Failure, List<SearchResultEntity>>> deep(
    SearchCriteriaEntity criteria, {
    void Function(SearchProgressEntity) onProgress,
    CancellationToken? cancel,
  });
}

abstract interface class CorpusRepository {
  Future<Either<Failure, List<CorpusSitemapEntity>>> index({bool refresh = false});
  Future<Either<Failure, List<CorpusHitEntity>>> latest({
    DateTime? since,
    int limit = 40,
    void Function(SearchProgressEntity) onProgress,
  });
  Future<Either<Failure, List<SearchResultEntity>>> scan(
    SearchCriteriaEntity criteria, {
    void Function(SearchProgressEntity) onProgress,
    CancellationToken? cancel,
  });
  Future<Either<Failure, List<SearchResultEntity>>> hydrate(
    List<CorpusHitEntity> hits, {
    String query = '',
    int limit = 15,
    void Function(SearchProgressEntity) onProgress,
  });
}

abstract interface class LibraryRepository {
  Future<Either<Failure, List<FavoriteEntity>>> favorites();
  Future<Either<Failure, Unit>> toggleFavorite(ArticleCardEntity card);
  Future<Either<Failure, List<OfflineArticleEntity>>> offline();
  Future<Either<Failure, List<HistoryEntryEntity>>> history();
  Future<Either<Failure, Unit>> recordHistory(HistoryEntryEntity entry);
  Future<Either<Failure, Unit>> clearHistory();
}

abstract interface class MirrorRepository {
  Future<Either<Failure, List<MirrorHealthEntity>>> probeAll();
  Future<Either<Failure, MirrorHealthEntity>> probe(String mirrorId);
  Future<Either<Failure, Unit>> resetHealth([String? mirrorId]);
}

abstract interface class SettingsRepository {
  Future<Either<Failure, AppSettingsEntity>> load();
  Future<Either<Failure, Unit>> save(AppSettingsEntity settings);
  Future<Either<Failure, ReaderPreferencesEntity>> loadReader();
  Future<Either<Failure, Unit>> saveReader(ReaderPreferencesEntity prefs);
}
```

---

## 8. Image Download

| Aspect | Rule |
| :--- | :--- |
| Source | `image.url` by default; `image.fullUrl` when `full = true` |
| Concurrency | 6 (`WorkerPool`) |
| Extensions | `.jpg .jpeg .png .gif .webp .avif .svg`; otherwise `.jpg` |
| Filename | `{index:03d}-{stem[:48]}{ext}`; stem sanitized `[^\w.-]` → `-` |
| Single failure | Continue; `partial = true` |
| Progress | `(done, total, currentUrl)` |
| Idempotent | If the file exists & size > 0, skip |
| Size cap | Reject files > 15 MB (prevent odd payloads) |
| Validation | Content-type must be `image/*` |

---

## 9. Share Intent (Android)

**Manifest (`android/app/src/main/AndroidManifest.xml`):**

```xml
<activity ...>
  <intent-filter>
    <action android:name="android.intent.action.SEND" />
    <category android:name="android.intent.category.DEFAULT" />
    <data android:mimeType="text/plain" />
  </intent-filter>
</activity>
```

**Service contract:**

```dart
class ShareIntentService {
  final ValueNotifier<String?> incomingUrl;
  Future<ShareIntentService> init();     // stream + initial media
  void handleShare(String? text, {bool fromLaunchIntent = false});
  void consume();
  void dispose();
}
```

Rules:
- Supported on **Android & iOS** (`Platform.isAndroid || Platform.isIOS`); desktop/web platforms return immediately.
- **Android**: receives `ACTION_SEND` (`text/plain`) via `AndroidManifest.xml` (`launchMode="singleTop"`).
- **iOS**: receives URLs/text via the pure-Swift zero-dependency `ShareExtension` target (`ios/ShareExtension/ShareViewController.swift`), which encodes a `receive_sharing_intent`-compatible payload into `UserDefaults(suiteName: "group.id.fread.app")` under `ShareKey` and opens `ShareMedia-id.fread.app:share`; `ios/Runner/SceneDelegate.swift` forwards cold/warm URLs to `AppDelegate.application(_:open:options:)` for `receive_sharing_intent`.
- `extractFirstUrl` accepts text + prose; take the first http(s) URL, strip trailing punctuation.
- `fromLaunchIntent = true` is deduped against `lastSharedUrl` (prevents duplicate opens on restore).
- `reset()` is always called after reading the initial intent.

---

## 10. Endpoint → Repository → Cubit Mapping

| UI action | Endpoint/Source | Repository | Cubit | State |
| :--- | :--- | :--- | :--- | :--- |
| Open feed | `GET /` | `FeedRepository.fetchSnapshot` | `FeedCubit` | `FeedState` |
| Change filter | local snapshot | `FeedRepository.loadView` | `FeedCubit` | `FeedState` |
| Unlock | normalizer + `GET /{path}` | `ArticleRepository.fetch` | `UnlockCubit` → `ArticleCubit` | `UnlockState` |
| Read article | `GET /{path}` | `ArticleRepository.fetch` | `ArticleCubit` | `ArticleState` |
| Quick search | `GET /`, `GET /rss` | `SearchRepository.quick` | `SearchCubit` | `SearchState` |
| Deep search | `GET /{path}` × N | `SearchRepository.deep` | `SearchCubit` | `SearchState` |
| Corpus search | Sitemap index + daily + articles | `CorpusRepository.scan/hydrate` | `CorpusCubit` | `CorpusState` |
| Discovery | Daily sitemap | `CorpusRepository.latest` | `CorpusCubit` | `CorpusState` |
| Favorite | prefs | `LibraryRepository` | `LibraryCubit` | `LibraryState` |
| Offline | article + images | `ArticleRepository.downloadOffline` | `LibraryCubit`/`ArticleCubit` | progress |
| History | prefs | `LibraryRepository` | `LibraryCubit` | `LibraryState` |
| Test mirrors | `GET /` per mirror | `MirrorRepository.probeAll` | `MirrorCubit` | `MirrorState` |
| Change theme/font | prefs | `SettingsRepository` | `ReaderSettingsCubit` | `ReaderSettingsState` |

---

## 11. Ethics & Politeness

- Maximum **1** home feed request per 60 seconds per session.
- RSS at most 1 per 120 seconds.
- Deep search at most 6 parallel requests; 60 total.
- Corpus at most 4 parallel requests; daily caches are reused.
- No aggressive scraping without pauses; no user-agent rotation.
- Respect `429`: stop, show a countdown, do not auto-retry.
- No cookies/session storage; every request is anonymous.
- Include attribution & the original link in the article footer.

---

## 12. Contract Checklist (Must Pass)

- [ ] The home fixture yields at least 1 card and a correct `unlockedCount`.
- [ ] The `items: [` fallback works when `resolve(...)` is removed.
- [ ] `isFeedEmpty = true` does not throw an error.
- [ ] The RSS fixture yields correct slug, creator, and date.
- [ ] The article fixture yields markdown, HTML, authors, TOC, and images.
- [ ] `eager.error` → `ARTICLE_NOT_FOUND` with status.
- [ ] HTML without a payload → `PARSE_FAILED`.
- [ ] Content-type `application/json` on an HTML page → `PARSE_FAILED`.
- [ ] HTTP 500 → retry 2× → `MIRROR_UNAVAILABLE`.
- [ ] HTTP 429 → no retry → `RATE_LIMITED`.
- [ ] `mailto:`/`javascript:` URLs → `INVALID_URL`.
- [ ] URLs with `utm_*` & fragments → same canonical form.
- [ ] The sitemap index contains only `/posts/`.
- [ ] Historical sitemaps are not re-fetched.
- [ ] Corpus scans verify all tokens.
- [ ] Hydration replaces slug titles with real titles.
- [ ] Avatar & ≤96 px images are excluded from the gallery.
- [ ] Markdown splicing places images after the correct anchor.
- [ ] Duplicate cold shares are ignored.
- [ ] No network requests from `ArticleScreen` in offline mode.