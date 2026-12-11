# System-Wide Analysis — Python Engine, Reference App & Dart Rewrite

**Version:** 1.0.0  
**Analysis sources:**
1. `../freedium/src/freedium/*.py` — Python CLI/TUI engine (source of data logic)
2. `../tuner/tuner-mobile` — architecture & design system blueprint
3. `birmehto/Freedium` — reference Flutter app (source of user features)

---

## 1. Ecosystem Overview

| Component | Role in fread | Language | Fate |
| :--- | :--- | :--- | :--- |
| `freedium` (Python CLI/TUI) | Fetch, parse, search, corpus logic | Python 3.11+ | **Rewritten** in Dart |
| `tuner-mobile` | DDD architecture, BLoC, DI, design system, docs | Dart/Flutter | Structure **adopted** |
| `birmehto/Freedium` | User features: library, offline, themes, mirrors, share | Dart/Flutter | Features **adopted**, rebuilt on the DDD architecture |
| `freedium-mirror.cfd` | HTML/RSS source | SvelteKit | Consumed |
| `medium.com/sitemap` | URL corpus | XML | Consumed |

**fread's scope of responsibility:** a read-only client. It does not host content, does not create mirrors, and does not store credentials. **There is no server component in fread at all** — the Python engine's behavior is ported into the app, so fetching, devalue decoding, sitemap scanning, ranking, and caching all execute inside the Flutter process on the device.

---

## 2. Analysis of the Python `freedium` Engine

### 2.1 Module Structure

| File | Lines (approx) | Responsibility |
| :--- | :-: | :--- |
| `client.py` | ~620 | HTTP client + all feed/RSS/article/search/image parsers |
| `models.py` | ~656 | Dataclasses, filters, text/date helpers, image extraction, markdown splicing, ranking |
| `devalue.py` | ~277 | SvelteKit `devalue`-style JavaScript literal parser |
| `corpus.py` | ~460 | Medium sitemap, slug scanning, discovery, hydration |
| `cli.py` | ~700 | argparse, subcommands, JSON output, search flows |
| `tui.py` | ~700 | prompt_toolkit dashboard, keybindings, panels |
| `render.py` | ~290 | Rich console: tables, panels, article view, help |
| `utils.py` | ~115 | Text width, fit, clipboard, open browser/path |
| `errors.py` | ~31 | Error hierarchy |
| `__init__.py` | — | Public exports |

### 2.2 Main Flow

```
CLI/TUI
  ├── feed [latest|trending|week|long]
  │     └── fetch_home() → _parse_home() → FeedSnapshot.cards_for(filter)
  │           ├── extract_streamed_payload(html)
  │           └── fallback _extract_card_arrays(html)
  ├── search <query> [--deep] [--all]
  │     ├── collect_cards() = items + randomItems + rss
  │     ├── search_cards() (AND tokens, weights for title/creator/collection/excerpt)
  │     ├── --deep: fetch_article() × N → hits*2 + quick score
  │     └── --all: MediumCorpus.scan() + hydrate_hits()
  ├── read <target>
  │     └── normalize_target() → fetch_article() → _parse_article()
  │           ├── extract_kit_data()
  │           ├── eager.article / markdown / html
  │           ├── extract_article_images()
  │           └── Article.markdown_with_images()
  └── convert <url>
        └── convert() = "{base}/{canonical}"
```

### 2.3 Engine Characteristics

| Aspect | Finding | Implication for fread |
| :--- | :--- | :--- |
| No browser | devalue payloads are parsed from HTML | Fully replicable in Dart, without WebView |
| In-memory cache | Home 60 s, RSS 120 s, article LRU 128 | Needs tiered cache + disk |
| Retry | 2×, backoff 0.7·2^n, no retry on 429 | ApiClient mirrors this |
| HTML treated as string | Regex + `extract_*` | Port regexes carefully (Unicode, DOTALL) |
| ThreadPoolExecutor | 6 workers for deep/image, 4 for corpus | Replaced with `WorkerPool` + `Isolate` |
| UTC dates | `datetime.now(timezone.utc)` | `DateTime.now().toUtc()` |
| No database | All results in memory | fread adds prefs + file store |
| 25M-URL corpus | Streaming scan + trim | Requires isolates + limits + date window |

### 2.4 `client.py` Method Inventory

| Method | Key behavior | Dart target |
| :--- | :--- | :--- |
| `__init__` | Base URL, timeout, retry, headers, cache | `ApiClient` + `Endpoint` |
| `close` / `__enter__` / `__exit__` | httpx lifecycle | `ApiClient.dispose()` |
| `_get` | Retry, 429 → RateLimit, 5xx → NetworkError | `ApiClient.getText` |
| `_get_html` | Validate status + content-type | `ApiClient.getHtml` |
| `fetch_home` | 60 s cache → `_parse_home` | `FeedRemoteDataSource.fetchSnapshot` |
| `_parse_home` | `unlockedCount`, devalue, fallback, empty/error | `FeedParser.parseHome` |
| `_extract_card_arrays` | Find `items: [` then parse array | `FeedParser.extractCardArrays` |
| `fetch_rss` | 120 s cache | `FeedRemoteDataSource.fetchRss` |
| `_parse_rss` | ET item iteration, dc:creator, pubDate | `RssParser.parse` |
| `normalize_target` | URL/freedium/slug → mirror path | `UrlNormalizer.normalizeTarget` |
| `fetch_article` | Normalize, LRU 128 cache, parse | `ArticleRemoteDataSource.fetch` |
| `_parse_article` | kit data → eager → fallback → metadata | `ArticleParser.parse` |
| `collect_cards` | items + random + RSS, dedupe | `SearchRemoteDataSource.collectCandidates` |
| `search` | quick + deep (limit 60, 6 workers) | `SearchRepository.quick/deep` |
| `convert` | URL → `{base}/{url}` | `UrlNormalizer.toMirror` |
| `download_images` | Parallel 6, safe names, URL→path map | `ArticleRemoteDataSource.downloadImages` |
| `article_text` | Markdown → plain text | `MarkdownUtils.toPlainText` |
| `search_deep_async` | Async wrapper | Not needed (Dart async is native) |

### 2.5 `models.py` Inventory

| Symbol | Behavior | Dart target |
| :--- | :--- | :--- |
| `BASE_URL` | `https://freedium-mirror.cfd` | `Endpoint.mirrorBase` |
| `FILTERS`, `FILTER_ALIASES` | 4 filters + aliases | `FeedFilter` |
| `strip_image_html` | Remove `<figure>/<picture>/<img>` from markdown | `MarkdownUtils.stripImageHtml` |
| `normalize_filter` | Alias → filter | `FeedFilter.fromWire` |
| `parse_datetime` | ISO/epoch/RFC → UTC | `DateUtils.parseAny` |
| `clean_text` | Unescape + strip tags + collapse whitespace | `TextUtils.clean` |
| `markdown_to_text` | Links → labels, strip markup, headings | `MarkdownUtils.toPlainText` |
| `parse_int` | Safe `int(float(x))` | `TextUtils.parseInt` |
| `absolute_url` | `//`, `/`, absolute | `UrlNormalizer.absolute` |
| `ArticleCard` + getters | `minutes`, `date_label`, `short_date` | Entity + `DateUtils` |
| `search_blob` | title+excerpt+creator+collection+slug | `SearchRanker.blob` |
| `FeedSnapshot.cards_for` | trending/week/long + dedupe | `FeedFilterService.apply` |
| `ArticleImage` | url/full/alt/caption/anchor | `ArticleImageEntity` |
| `_plain_fragment` | HTML fragment → text | `TextUtils.plainFragment` |
| `_int_attr` | Safe numeric attribute | `TextUtils.parseIntOrNull` |
| `extract_article_images` | Filter avatars/small images, caption, anchor | `ImageExtractor.extract` |
| `_normalize_for_match` | casefold + strip markup | `MarkdownSplicer.normalize` |
| `_normalize_with_map` | Normalize + position map | `MarkdownSplicer.normalizeWithMap` |
| `Article.markdown_with_images` | Splice images by anchor | `MarkdownSplicer.splice` |
| `Page` | page/perPage/total | `PaginationEntity<T>` |
| `dedupe_cards` | Dedupe by slug | `IterableX.dedupeBySlug` |
| `paginate` | Page slicing | `PaginationUtils.paginate` |
| `card_from_feed` | Raw → card, drop quote/stat | `FeedParser.cardFromRaw` |
| `_term_pattern` | `(?<!\w)term` | `SearchRanker.termPattern` |
| `matches_terms` | AND tokens | `SearchRanker.matchesAll` |
| `search_cards` | Weights 6/3/2/1 + occurrences | `SearchRanker.rank` |

### 2.6 `devalue.py` Inventory

| Symbol | Behavior | Dart target |
| :--- | :--- | :--- |
| `DevalueError` | Error with offset + snippet | `DevalueException` |
| `_Parser._skip_ws/_peek/_expect` | Primitive tokenizer | `DevalueParser` |
| `parse_value` | `{`, `[`, `"`, numbers, identifiers | `parseValue` |
| `_parse_identifier_value` | true/false/null/undefined/NaN/Infinity/void 0 | `parseIdentifierValue` |
| `_parse_number` | int/float | `parseNumber` |
| `_parse_string` | Escapes `\n`, `\x`, `\u`, surrogate pairs | `parseString` |
| `_parse_array` | List | `parseArray` |
| `_parse_object` | Map; quoted/identifier keys | `parseObject` |
| `parse_literal` | Parse + end offset | `parseLiteral` |
| `extract_streamed_payload` | All `resolve(n,()=>` → find the one with `items` | `SveltePayload.extractStreamed` |
| `extract_kit_data` | `kit.start(...)` → `data:[` | `SveltePayload.extractKitData` |
| `extract_js_object` | `key:` → object literal | `SveltePayload.extractJsObject` |
| `extract_js_string` | `key:` → string | `SveltePayload.extractJsString` |

**Critical porting notes:**
- devalue strings are **double-quoted only**; single quotes are invalid.
- `undefined`, `NaN`, `Infinity` map to `null`.
- `void <expr>` → `null` (parse the following expression).
- Bare identifiers → return the identifier as a string (tolerant), do not crash.
- Surrogate pairs `\uD83D\uDE00` must be combined into a single code point.
- `_find_payload_start` failure → `DevalueException`, not a generic exception.
- The parser must stop exactly at the end of a value; the offset is used for fallback.

### 2.7 `corpus.py` Inventory

| Symbol | Behavior | Dart target |
| :--- | :--- | :--- |
| `default_cache_dir` | `~/.cache/freedium/corpus` | `CorpusCacheStore.directory` |
| `SitemapEntry` | url + day + filename | `CorpusSitemapEntity` |
| `CorpusHit` | url/slug/title/date/score | `CorpusHitEntity` |
| `slug_text` | Path → slug text | `SlugUtils.slugText` |
| `title_from_slug` | Slug → provisional title | `SlugUtils.titleFromSlug` |
| `day_from_url` | Extract date from URL | `SlugUtils.dayFromUrl` |
| `_atomic_write` | Write `.tmp` → rename | `FileUtils.writeAtomic` |
| `MediumCorpus.__init__` | HTTP client + cache dir | `CorpusRemoteDataSource` |
| `_get` | Retry 3× for sitemaps | `ApiClient.getBytes` |
| `sitemap_index` | 12 h cache + 1 h memory, filter `/posts/` | `index()` |
| `select_days` | Filter since/until | `CorpusRepository.selectDays` |
| `_cache_path` | `sitemaps/{filename}` | `CorpusCacheStore.dayPath` |
| `_day_stale` | Today 6 h; historical immutable | `CorpusCacheStore.isStale` |
| `day_urls` | Fetch/cache + all `<loc>` | `dayUrls()` |
| `scan` | AND tokens on slug, trim, progress | `scan()` |
| `latest` | Newest day → oldest, stop at limit | `latest()` |
| `cache_stats` | File count + bytes | `cacheStats()` |
| `hydrate_hits` | Fetch articles, verify, real cards | `hydrate()` |

### 2.8 `cli.py` / `tui.py` / `render.py`

| Python | fread equivalent |
| :--- | :--- |
| `browse` subcommand | `FeedScreen` + `UnlockCubit` |
| `feed --filter --page --json` | `FeedCubit` + `FeedFilter` + pagination |
| `search` (many flags) | `SearchScreen` 3 modes + `SearchCriteriaEntity` |
| `read --images --open` | `ArticleScreen` + gallery + share |
| `convert` | `UnlockCubit` |
| `--cache-dir`, `--timeout`, `--base-url` | `Settings` / `--dart-define` |
| Rich table/panel | `Fread*` widgets |
| TUI keybindings | UI actions / bottom sheets |
| `copy_to_clipboard` | `Clipboard.setData` |
| `open_in_browser` | `url_launcher` |
| `format_count` | `NumberFormat.compact` |

### 2.9 Complete CLI → UI Map

| Command | Flag / argument | fread equivalent |
| :--- | :--- | :--- |
| `browse` | — | `MainScreen` + `FeedScreen` |
| `feed` | `filter` | `FeedFilter` chips |
| `feed` | `--page`, `--per-page` | Pagination + infinite scroll |
| `feed` | `--limit` | Display cap (20/page) |
| `feed` | `--excerpts` | Excerpts always shown on cards |
| `feed` | `--urls` | Card sheet: copy/open URL |
| `feed` | `--json` | Not applicable (UI) |
| `search` | `query` | `SearchCriteriaEntity.query` |
| `search` | `--deep` | `SearchMode.deep` |
| `search` | `--deep-limit` | `deepLimit` (default 60) |
| `search` | `--all` / `--corpus` | `SearchMode.corpus` |
| `search` | `--since` / `--until` | Range chips + custom range |
| `search` | `--workers` | Internal (`WorkerPool`) |
| `search` | `--hydrate` | `hydrateLimit` (default 15; 0 = off) |
| `search` | `--max-results` | `corpusMaxResults` (4,000) |
| `search` | `--refresh-index` | `Reload index` action in the corpus panel |
| `search` | `--yes` | Confirmation dialog for the `All` range |
| `search` | `--page`, `--per-page` | Result pagination |
| `discover` | `--since`, `--until` | `CorpusLatestScreen` range chips |
| `discover` | `--limit` | `limit` (engine default 40; CLI 60; UI 40) |
| `discover` | `--hydrate N` | `Fetch real titles` action for the top N |
| `discover` | `--urls` | Item sheet: copy/open URL |
| `read` | `target` | `ArticleRouteArgs.target` |
| `read` | `--format markdown/html/text` | Export/copy (Markdown, HTML, text) |
| `read` | `--save PATH` | Share `.md`/`.html` files |
| `read` | `--images DIR`, `--full-images` | Offline download + full-size preference |
| `read` | `--no-images` | Export Markdown without image markers |
| `read` | `--frontmatter` | Export option "include metadata" |
| `read` | `--no-pager` | Not applicable (reader replaces pager) |
| `convert` | `url` | `UnlockCubit.submit` |
| `convert` | `--copy` | `Copy mirror link` action |
| `convert` | `--open` | `Open in browser` action |
| `images` | `target`, `--download`, `--full` | Gallery + offline download |
| `images` | `--open N` | Image viewer + open in browser |
| global | `--base-url` | `--dart-define=MIRROR_BASE_URL` / mirror preference |
| global | `--timeout` | `EnvConfig` timeouts |
| global | `--cache-dir` | `CorpusCacheStore` in the app cache dir |
| global | `--version` | `AboutScreen` |

---

## 3. Analysis of `birmehto/Freedium`

### 3.1 Stack

| Area | birmehto choice | fread choice |
| :--- | :--- | :--- |
| State | Riverpod 3 | **BLoC/Cubit (`SafeCubit`)** |
| DB | Drift + SQLite | **SharedPreferences + file store** |
| Reader | `webview_flutter` + CSS/JS injection | **Native HTML render** (`flutter_widget_from_html_core`), WebView fallback |
| Fonts | `google_fonts` (runtime/bundled assets) | **Local font assets** (SpaceGrotesk/Ubuntu/SpaceMono/Literata) |
| Icons | `lucide_icons_flutter` | **`tabler_icons_plus`** |
| Navigation | `Navigator` + manual shell | **AutoRoute 11** |
| Share | `receive_sharing_intent`, `share_plus` | Same (retained) |
| Theme | 5 reader modes + app light/dark | **Dark-only chrome** + 5 reader modes |

### 3.2 Features That Must Exist (parity)

| birmehto feature | Original implementation detail | fread plan |
| :--- | :--- | :--- |
| Unlock form | `home_controller.dart`, `ArticleUrl` validation | `UnlockCubit` + `UrlNormalizer` |
| Favorites library | Drift table + snapshot | `LibraryStore` JSON in prefs/file |
| Offline copy | Store HTML/images in app support | `ArticleFileStore` |
| 5 reading themes | `ReaderThemeMode` + CSS | `ReaderPalette` + `FreadReaderSurface` |
| Font & size | `ReaderSettings` clamp 12–28 | `ReaderPreferencesEntity` |
| 5-mirror fallback | `MirrorCatalog` + `ArticleResolver` | `MirrorResolver` (native/web) |
| Health tracking | 3 failures → unavailable | `MirrorHealthEntity` persisted |
| WebView reader | CSS/JS injection, host navigation | Minimal `WebFallbackScreen` |
| Share intent | `ShareIntentService` dedupe | `ShareIntakeCubit` |
| Rate/support | Dialog | `AboutScreen` |
| History? | None | **Added** `HistoryEntryEntity` |

### 3.3 Lessons from birmehto

1. **URL normalization is a bug magnet.** `ArticleUrl` handles markdown links, bare hosts, fake schemes, control chars, ports, userinfo. fread **must** use one equivalent normalizer.
2. **Fallback needs an `attempted` set.** Without it, two mirrors can ping-pong forever.
3. **Health must live for the session.** A new mirror instance per resolve discards what was learned.
4. **Corrupt preferences must be clamped**, not trusted (font size, theme).
5. **Cold share intents are duplicated** by Android on restore.
6. **WebView is not the primary reader** — slow, no full offline, hard to test.

---

## 4. Python → Dart Rewrite Matrix

### 4.1 Modules & Target Files

| Python | Dart | Type |
| :--- | :--- | :--- |
| `client.py` (HTTP+parse) | `feed_remote_datasource.dart`, `article_remote_datasource.dart`, `search_remote_datasource.dart` | Split per domain |
| `client._parse_*` | `feed_parser.dart`, `rss_parser.dart`, `article_parser.dart` | Pure functions |
| `models.py` (helpers) | `text_utils.dart`, `date_utils.dart`, `url_normalizer.dart`, `markdown_utils.dart` | Pure functions |
| `models.extract_article_images` | `image_extractor.dart` | Pure functions |
| `models.markdown_with_images` | `markdown_image_splicer.dart` | Pure functions |
| `models.search_cards` | `search_ranker.dart` | Pure functions |
| `devalue.py` | `devalue_parser.dart` + `svelte_payload.dart` | Class + functions |
| `corpus.py` | `corpus_remote_datasource.dart` + `corpus_cache_store.dart` + `sitemap_parser.dart` | I/O + parser |
| `errors.py` | `error_handler.dart` (`Failure`, `ErrorCode`) | Class |
| `utils.py` | `date_utils.dart`, clipboard/url services | Functions |
| `render.py`/`tui.py`/`cli.py` | `presentation/**` + `bloc/**` | UI |

### 4.2 Behavior Matrix

| # | Python behavior | Detail to preserve | Dart |
| :-: | :--- | :--- | :--- |
| 1 | `card_from_feed` | Drop quote/stat, empty slug, title fallback, absolute image | `FeedParser.cardFromRaw` |
| 2 | `cards_for` | trending fallback, week cutoff 7 days UTC, long ≥12 | `FeedFilterService.apply` |
| 3 | `dedupe_cards` | Keep first occurrence | `dedupeBySlug` |
| 4 | `search_cards` | AND word-start, weights 6/3/2/1, +occurrences | `SearchRanker.rank` |
| 5 | `search_blob` | casefold, join 5 fields | `SearchRanker.blob` |
| 6 | `matches_terms` | casefold, all tokens | `SearchRanker.matchesAll` |
| 7 | `_term_pattern` | `(?<!\w)` (not a trailing word boundary) | `RegExp(r'(?<!\w)' + escaped)` |
| 8 | Deep search | limit 60, 6 workers, hits×2 + quick | `SearchRepository.deep` |
| 9 | `normalize_target` | URL/mirror/slug, host path, regex | `UrlNormalizer.normalizeTarget` |
| 10 | `convert` | Drop fragment, keep query, base + URL | `UrlNormalizer.toMirror` |
| 11 | `_parse_home` | unlockedCount regex, payload, empty/error | `FeedParser.parseHome` |
| 12 | `_extract_card_arrays` | `(?<![\w$])items\s*:\s*\[` | `FeedParser.extractCardArrays` |
| 13 | `_parse_rss` | dc:creator, RFC-822, guid slug | `RssParser.parse` |
| 14 | `_parse_article` | kit → eager → fallback → error payload | `ArticleParser.parse` |
| 15 | `strip_image_html` | Drop figure/picture/img, tidy blank lines | `MarkdownUtils.stripImageHtml` |
| 16 | `extract_article_images` | Filter avatar/≤96, caption, 180-char anchor | `ImageExtractor.extract` |
| 17 | `markdown_with_images` | Normalize + map, lengths 70→15, unplaced section | `MarkdownSplicer.splice` |
| 18 | `download_images` | 6 workers, safe extensions, filenames, mapping | `ArticleRemoteDataSource` |
| 19 | `sitemap_index` | Filter `/posts/`, 12 h cache, sort by day | `CorpusRemoteDataSource.index` |
| 20 | `day_urls` | 6 h stale, historical immutable, loc regex | `CorpusRemoteDataSource.dayUrls` |
| 21 | `scan` | AND slug, occurrence score, trim 2×, max 4000 | `CorpusRemoteDataSource.scan` |
| 22 | `latest` | Newest→oldest day, stop at limit | `CorpusRemoteDataSource.latest` |
| 23 | `hydrate_hits` | Verify tokens, +3 title score, real cards | `CorpusRepository.hydrate` |
| 24 | `article_text` | Markdown → text, headings, link labels | `MarkdownUtils.toPlainText` |
| 25 | `parse_datetime` | ISO, epoch, RFC, UTC timezone | `DateUtils.parseAny` |
| 26 | `clean_text` | Unescape HTML, strip tags, collapse whitespace | `TextUtils.clean` |
| 27 | `absolute_url` | `//`→https, `/`→base, absolute | `UrlNormalizer.absolute` |

### 4.3 Intentional Differences

| Python | fread | Reason |
| :--- | :--- | :--- |
| ThreadPoolExecutor | `WorkerPool` + `Isolate` | Dart has a single UI thread; isolates for CPU work |
| Memory-only cache | Memory + disk + prefs | Offline & fast startup |
| JSON/CLI output | Entities + UI | Mobile app |
| `print`/Rich | Widgets | UI |
| Argparse | Settings/UI | No CLI |
| No history | History + progress | Mobile feature |
| No themes | 5 reading themes | birmehto feature |
| No mirror fallback | 5 mirrors + health | birmehto feature |

### 4.4 Type Mapping

| Python | Dart | Notes |
| :--- | :--- | :--- |
| `str` | `String` | Unicode code units; beware of surrogates |
| `int/float` | `int/double` | `num` for devalue payloads |
| `bool` | `bool` | — |
| `None` | `null` | — |
| `list[T]` | `List<T>` | — |
| `dict[str, Any]` | `Map<String, dynamic>` | — |
| `datetime` | `DateTime` (UTC) | Store as ISO |
| `date` | `DateTime` (00:00 UTC) | Sitemaps |
| `Path` | `File`/`Directory` | `path_provider` |
| `re.Pattern` | `RegExp` | Mind `multiLine`, `dotAll` |
| `ET.fromstring` | `XmlDocument.parse` (`package:xml`) | RSS/sitemaps |
| `httpx.Response` | `Response<String>` | Dio plain |
| `tuple[A,B]` | record `(A, B)` or an entity | — |

---

## 5. Concurrency & Isolates

| Python operation | Python | Dart |
| :--- | :--- | :--- |
| Deep search over 60 articles | `ThreadPoolExecutor(6)` | `WorkerPool(6)` + batched `Future.wait` |
| Image downloads | `ThreadPoolExecutor(6)` | `WorkerPool(6)` |
| Sitemap scan | `ThreadPoolExecutor(4)` | `WorkerPool(4)` + `Isolate.run` for regex batches |
| Daily sitemap fetch | parallel 4 | `WorkerPool(4)` |
| Large article parse | synchronous | `Isolate.run` if > 300 KB |
| Progress | callback | `void Function(Progress)` + throttle |
| Cancellation | none | `CancellationToken` + generation guard |

**Isolate rules:**
- Send primitive `String`/`List<String>`/`Map`; never send Freezed entities or `RegExp`.
- Cap batches at 2,000 URLs per isolate so isolate startup does not dominate.
- Scan results return as `List<Map<String, dynamic>>` and are then `fromJson`-ed.

---

## 6. Risks & Decision Gates

| # | Risk | Impact | Mitigation | Status |
| :-: | :--- | :--- | :--- | :--- |
| 1 | Mirror markup changes | Feed/article fails | Layered parsers + fixtures + WebView fallback + reporting | Accepted |
| 2 | Mirror dies permanently | Cannot read | 5 mirrors + archive + offline | Accepted |
| 3 | Very large corpus (25M URLs) | UI freeze / quota | Isolates, date window, cache, 4,000 cap | Accepted |
| 4 | Mirror rate limiting | 429 | Aggressive cache, no auto-retry, countdown | Accepted |
| 5 | Article + image memory | OOM | LRU 128, image downsampling, 15 MB cap | Accepted |
| 6 | Catastrophic regex backtracking | ANR | Simple regexes, no nested quantifiers, long-input tests | Accepted |
| 7 | devalue payload format changes | Parse failure | JS object/string fallbacks, strict tests | Accepted |
| 8 | Weird URLs from share | Crash/SSRF | Strict `UrlNormalizer`, http(s) only, reject userinfo/invalid ports | Accepted |
| 9 | Partially downloaded images | Article looks broken | `partial` flag + placeholder + re-download | Accepted |
| 10 | Corrupt prefs | Crash on start | Try/catch + defaults + delete key | Accepted |
| 11 | HTML renderer lacks a tag | Poor rendering | WebView fallback + base styling | Accepted |
| 12 | Serif font licensing | Legal | Use Literata (OFL) & ship its license | Verify during implementation |

### Decision Gates (decided in this document)

1. **Primary reader = native HTML render**, not WebView. WebView is fallback only.
2. **DB = JSON prefs + file store**, not Drift, to preserve tuner dependency parity.
3. **All 5 mirrors are retained**, but only `native` mirrors are parsed; the rest use WebView.
4. **Corpus is bounded** by a date range + `maxResults` 4,000 + hydrate 15.
5. **Dark-only chrome**, reading themes are separate.
6. **Share-in works on both Android & iOS** (Android `ACTION_SEND` + native Swift iOS `ShareExtension` sharing `group.id.fread.app`).
7. **No accounts/sync** in v1.

---

## 7. Test Migration

| Python test | Focus | Dart test |
| :--- | :--- | :--- |
| `test_client.py::test_fetch_home_parses_fixture` | Home payload | `feed_parser_test.dart` |
| `test_client.py::test_fetch_home_is_cached_until_refresh` | 60 s cache | `feed_datasource_test.dart` |
| `test_client.py::test_card_array_fallback_finds_items` | Array fallback | `feed_parser_test.dart` |
| `test_client.py::test_all_filters_have_cards` | 4 filters | `feed_filter_test.dart` |
| `test_client.py::test_fetch_article_parses_markdown_and_metadata` | Article | `article_parser_test.dart` |
| `test_client.py::test_fetch_article_maps_error_payload` | Error payload | `article_parser_test.dart` |
| `test_client.py::test_fetch_article_rejects_page_without_payload` | Parse failure | `article_parser_test.dart` |
| `test_client.py::test_http_errors_become_network_errors` | Error mapping | `api_client_test.dart` |
| `test_client.py::test_non_html_response_is_a_parse_error` | Content-type | `api_client_test.dart` |
| `test_client.py::test_fetch_rss_parses_items` | RSS | `rss_parser_test.dart` |
| `test_client.py::test_collect_cards_merges_feed_and_rss` | Merge | `search_datasource_test.dart` |
| `test_client.py::test_search_finds_local_matches` | Quick | `search_ranker_test.dart` |
| `test_client.py::test_search_deep_scans_article_bodies` | Deep | `search_repository_test.dart` |
| `test_client.py::test_normalize_target` | Normalization | `url_normalizer_test.dart` |
| `test_corpus.py` | Sitemap/scan/latest/hydrate | `corpus_*_test.dart` |
| `test_models.py` | Filters/helpers/rank | `models_*_test.dart` |
| `test_images.py` | Extraction/splicing | `image_*_test.dart` |
| `test_devalue.py` (if present) | Literal parser | `devalue_parser_test.dart` |

Target: **≥ 120 Dart tests** covering every behavior branch above.

---

## 8. Not Ported

| Python | Reason |
| :--- | :--- |
| `prompt_toolkit` TUI | Replaced by the Flutter UI |
| `rich` rendering | Replaced by widgets |
| `argparse` | Replaced by UI settings |
| `webbrowser`/`open_path` | Replaced by `url_launcher`/share |
| `--json` output | Not relevant |
| `asyncio` wrapper `search_deep_async` | Dart async is native |
| Terminal clipboard | Flutter `Clipboard` |

---

## 9. Analysis Conclusions

1. **Fully rewritable.** All data comes from static HTML/XML; there is no browser, API key, or server state to replicate.
2. **The biggest risk is not the algorithms but the markup.** Investment must go into layered parsers, fixtures, and fallbacks, not the UI.
3. **birmehto provides mature UX patterns** (URL normalization, health-based fallback, reading themes, offline), but its architecture (Riverpod/Drift/WebView-first) is replaced for consistency with tuner.
4. **The corpus is a differentiator**, but must be aggressively bounded on mobile (isolates, date window, cache, limits).
5. **No backend means no operational cost**, but also no control over the source. Offline and mirror fallback are resilience features, not extras.