# fread — Feature Catalog & Specification

**Version:** 1.0.0  
**Coverage:** `FR-001`–`FR-200`  
**Parity references:** `birmehto/Freedium` (user features) · `freedium` Python (data capabilities)  
**Architecture:** see [ARCHITECTURE.md](ARCHITECTURE.md)

---

## 1. Feature Map

| ID | Module | Summary | Cubit | Screen |
| :--- | :--- | :--- | :--- | :--- |
| `FR-001` | Onboarding | 3 concept slides + share-intent explanation (Android) | `AppSettingsCubit` | `OnboardingScreen` |
| `FR-010` | Unlock | Paste URL / share-in / convert to mirror | `UnlockCubit` | `FeedScreen`, `ShareIntake` |
| `FR-020` | Mirror | 5-source catalog, health, auto-fallback | `MirrorCubit`, `MirrorResolver` | `MirrorSettingsScreen`, `ArticleScreen` |
| `FR-030` | Feed | Home snapshot, 4 filters, pagination, refresh | `FeedCubit` | `FeedScreen` |
| `FR-040` | Reader | Parse & render articles, metadata, TOC | `ArticleCubit` | `ArticleScreen` |
| `FR-050` | Images | Extraction, rendering, download, gallery | `ArticleCubit` | `ArticleScreen`, `ImageGalleryScreen` |
| `FR-060` | Progress | Reading progress, TOC jump, resume | `ArticleCubit` | `ArticleScreen` |
| `FR-070` | Quick search | Search titles/excerpts/creators/collections | `SearchCubit` | `SearchScreen` |
| `FR-080` | Deep search | Scan candidate article bodies | `SearchCubit` | `SearchScreen` |
| `FR-090` | Corpus | Medium sitemap: discovery + search | `CorpusCubit` | `SearchScreen`, `CorpusLatestScreen` |
| `FR-100` | Favorites | Save articles + card snapshots | `LibraryCubit` | `LibraryScreen` |
| `FR-110` | Offline | Download articles + images, read without a network | `LibraryCubit`, `ArticleCubit` | `LibraryScreen`, `ArticleScreen` |
| `FR-120` | History | Record reads + last progress | `LibraryCubit` | `LibraryScreen` |
| `FR-130` | Reading theme | 5 themes, 4 fonts, size 12–28, line-height | `ReaderSettingsCubit` | `ReaderAppearanceScreen` |
| `FR-140` | Mirror preferences | Choose primary mirror, fallback, reset health | `MirrorCubit` | `MirrorSettingsScreen` |
| `FR-150` | Storage | Cache statistics, budget, clearing | `AppSettingsCubit` | `StorageSettingsScreen` |
| `FR-160` | Sharing | Share-out, copy link, open original/mirror | — | `ArticleScreen` |
| `FR-165` | Export | Copy/share Markdown, text, HTML | `ArticleCubit` | `ArticleScreen` |
| `FR-170` | Resilience | Error, empty, offline, retry, fallback | all | all |
| `FR-180` | About & support | Version info, sources, support dialog | — | `AboutScreen` |
| `FR-200` | Localization | ID (template) & EN | `AppSettingsCubit` | all |

---

## 2. `FR-001` Onboarding & First Run

**Goal:** explain the product's value without forcing a login, then set initial preferences.

**Flow:**
1. `SplashScreen` loads `AppSettingsEntity`, `ReaderPreferencesEntity`, mirror health, and a cold share intent (Android & iOS).
2. If `onboardingDone == false` → `OnboardingScreen`.
3. 3 slides:
   - **Read without a paywall** — paste a Medium link, fread picks a mirror.
   - **Read calmly** — no ads, no distractions, adjustable reading theme.
   - **Save & read offline** — favorites and offline copies persist.
4. Actions: `Skip` and `Start`. Both write `onboardingDone = true`.
5. Go directly to `MainScreen` Feed tab (no login).

**Rules:**
- Onboarding does not request notification permission.
- Share-in works on both Android (`ACTION_SEND`) and iOS (`ShareExtension`) without requesting extra permissions.
- If restoring a cold share intent yields a valid URL, onboarding is **skipped** and `ArticleScreen` opens directly.

**Acceptance:**
- [ ] The second cold start does not show onboarding.
- [ ] A cold share on first run opens the article directly.
- [ ] Onboarding text is available in ID & EN.

---

## 3. `FR-010` Unlock (Paste / Convert / Share-In)

**Goal:** one entry point that turns a Medium link into a readable mirror link.

**Accepted inputs:**
- Full Medium URL: `https://medium.com/@user/title-abc123`
- Publication URL: `https://blog.example.com/post-abc` is **rejected** (not Medium) with a clear message.
- Mirror URL: `https://freedium-mirror.cfd/...`
- Markdown link: `[title](https://medium.com/...)`
- Share text containing one URL + prose.
- Plain slug: `fludev/post-37b73ebd4430` (treated as a mirror path).

**Normalization (must be identical for all entry points):**
1. Trim whitespace and `'` / `"` quotes.
2. Extract the first URL from share text (regex `https?://...`), strip trailing punctuation.
3. Reject non-http(s) schemes (`mailto:`, `javascript:`) **before** promoting to `https://`.
4. Reject URLs > 4,096 chars, containing control chars, or with `userInfo`.
5. Host must contain a dot; port 1–65535.
6. Drop the fragment.
7. Remove tracking params: `utm_*`, `fbclid`, `gclid`, `mc_cid`, `mc_eid`, `ref`, `source`, `feature`, etc.
8. Lowercase scheme & host; strip a trailing root dot.

**Conversion to mirror:**
```
convert(target) = "{mirrorBase}/{canonicalOriginalUrl}"
```
- If the target is already a mirror URL → return it as-is.
- If the target is a mirror path (`pub/slug`) → `https://{mirrorBase}/{path}`.
- If the target is not Medium → `INVALID_URL` before any request.

**UI behavior:**
- Field with inline validation after the first submit.
- `Open` button disabled when empty; loading indicator while resolving.
- `Paste` reads the clipboard; `Clear` empties the field.
- If valid: `UnlockCubit` stores `lastTarget`, records history, and pushes `ArticleScreen`.
- If invalid: a specific message (`Enter a Medium link`, `Link is too long`, etc.).
- Share intent received while the app is open: fill the field, show a `Link shared` banner, then auto-open (can be disabled in Settings).

**Additional actions after a successful conversion:**
- `Open` → `ArticleScreen`.
- `Copy mirror link` → clipboard + `Link copied` toast.
- `Open in browser` → `url_launcher` to the mirror URL (without leaving app state).
- `Share mirror link` → share sheet.

**Acceptance:**
- [ ] All input forms above produce the same canonical URL for the same article.
- [ ] `mailto:` never becomes a fake host.
- [ ] URLs with `utm_source` & a fragment produce the same URL as without them.
- [ ] Cold & hot shares use the same code path.

---

## 4. `FR-020` Mirror Resolution & Health Fallback

**Default catalog (attempt order):**

| # | ID | Name | URL pattern | Mode |
| :-: | :--- | :--- | :--- | :--- |
| 1 | `freedium` | Freedium | `https://freedium-mirror.cfd/{original}` | **Native parse** |
| 2 | `mirror` | Freedium Web | `https://freedium-mirror-web.vercel.app/read?url={original}` | WebView |
| 3 | `freedium-legacy` | Freedium (backup) | `https://freedium.cfd/{original}` | Native best-effort + WebView fallback |
| 4 | `archive-ph` | Archive.ph | `https://archive.ph/newest/{url}` | WebView |
| 5 | `archive-is` | Archive.is | `https://archive.is/newest/{url}` | WebView |

> `{original}` = URL-encoded; `{url}` = raw URL (archive-style).
> `freedium.cfd` is treated as native **best-effort**: if its payload is unrecognized, the resolver automatically falls back to WebView.

**Selection rules:**
- The user's chosen mirror is always tried first; the rest follow catalog order.
- A mirror becomes `unavailable` after **3 consecutive failures**.
- If all mirrors are `unavailable`, the catalog is reset once and retried (avoid a dead end).
- Fallback must not repeat a mirror already tried for the same article (`attempted` set).
- `autoFallback = false` → only the selected mirror; failure immediately offers an offline copy / manual WebView.

**Health statuses:**

| Status | Meaning | UI |
| :--- | :--- | :--- |
| `healthy` | Last success < 10 minutes ago, 0 failures | Lime dot + "Ready" |
| `degraded` | 1–2 consecutive failures | Amber dot + "Unstable" |
| `down` | ≥ 3 failures | Red dot + "Unavailable" |
| `unknown` | Never used | Gray dot + "Not tested" |

**Native vs Web:**
- Native parsing only for SvelteKit Freedium-compatible mirrors.
- Non-native mirrors open in `WebFallbackScreen` with `webview_flutter`, no dangerous JS injection, and only as a last resort.
- If an article is already stored offline, offline **always** wins over WebView.

**Acceptance:**
- [ ] A failure on mirror 1 automatically tries mirror 3 (native) before WebView.
- [ ] Health persists for the app session and is shown in Settings.
- [ ] `Reset health` returns all mirrors to `unknown/healthy` for retry.
- [ ] There is no unbounded fallback loop.

---

## 5. `FR-030` Feed & Filters

**Source:** `GET {mirrorBase}/` (SvelteKit snapshot) + `GET {mirrorBase}/rss` to enrich search.

**Snapshot contents:**
- `items` — primary feed cards.
- `randomItems` — trending candidates.
- `unlockedCount` — total articles ever unlocked by the mirror.
- `isFeedEmpty` & `backendError` — mirror backend status.
- `fetchedAt` — fetch time.

**Filters (semantics identical to the Python engine):**

| Filter | Label | Rule |
| :--- | :--- | :--- |
| `latest` | Latest | `items` as-is (dedupe by slug) |
| `trending` | Trending | `randomItems`, falling back to `items` when empty |
| `week` | This week | `items` with `publishedAt >= now - 7 days` |
| `long` | Long reads | `items` with `readingTime >= 12` minutes |

**Behavior:**
- Filters live in state; switching **does not** trigger a new request (unless the cache is stale).
- Each chip shows the card count for the current snapshot (e.g. `Trending 24`).
- Pull-to-refresh forces `refresh: true` and shows a new timestamp.
- Local pagination of 20 items/page; infinite scroll loads the next page from the same snapshot.
- `cardType` `quote`/`stat` are dropped; empty `slug` is dropped.
- Dedupe by `slug` (keep the first occurrence).
- `unlockedCount` is shown as a telemetry pill in the feed header.
- `isFeedEmpty = true` → empty state "The mirror has no articles yet"; `backendError` → error state with retry.
- The feed snapshot is written to disk; when offline, show the last snapshot + an `Offline mode` banner.

**Acceptance:**
- [ ] The four filters produce different card counts per their rules.
- [ ] Refresh does not duplicate cards.
- [ ] A snapshot older than 15 minutes triggers a fetch on open.
- [ ] Offline shows the last snapshot, not a blank screen.

---

## 6. `FR-040` Article Reader

**Source:** `GET {mirrorBase}/{path}`.

**Payload parsing:**
1. `kit.start(app, element, { data: [...] })` → find the `data` entry with `eager` or `slug`.
2. `eager.article` → metadata; `eager.markdown` → markdown; `eager.html` → body HTML; `eager.cacheStatus`.
3. `eager.error` → `ArticleNotFound` with status & message.
4. Fallback: `article:` object literal, `markdown:` / `html:` string literal.
5. If everything is empty → `PARSE_FAILED`.

**Metadata shown:**
- Title, subtitle, author list (join `, `; fallback "Unknown author").
- Reading time (string from the mirror), publish & update dates.
- Cover image (`postImage`/`image`), `Free` badge when `isFree`.
- Collection (if present on the card), mirror source, `cacheStatus` (e.g. "HIT"/"MISS") as small telemetry.
- Image count & estimated offline size.

**Rendering:**
- The article body renders from **HTML** with `flutter_widget_from_html_core`, using the active reading-theme tokens.
- Markdown is stored as a text/plain fallback (for search & export), **not** the primary render path.
- Images render with `cached_network_image`; shimmer placeholder; error placeholder.
- Links inside the article render without underline (`text-decoration: none`): `#heading` anchors jump in-page; Medium article links (including mirror-wrapped and custom-domain hex-ID Medium posts via `UrlNormalizer.isMediumArticleUrl`) open a new `ArticleScreen`; other HTTP(S) domains open inside `InAppBrowserScreen` (`/browser`), which also intercepts Medium redirects/links back into `ArticleScreen`; non-HTTP schemes use `url_launcher`.
- Tables, blockquotes, code blocks, lists, headings are styled per the design system.
- No ads, recommendations, or mirror elements beyond the metadata.

**Actions:**
- Favorite (toggle), Download offline, Share, Open original, Open in mirror, Copy link, Table of contents, Reading appearance, Try another mirror.
- Pull-to-refresh the article (except in offline mode).

**State:**
`initial → loading → loaded(article) | error(failure, canRetry, canFallback, hasOffline)`.

**Acceptance:**
- [ ] An article with empty markdown but present HTML still renders.
- [ ] `eager.error` maps to `ARTICLE_NOT_FOUND`, not a parse error.
- [ ] Articles > 300 KB cause no frame drops (parse in an isolate).
- [ ] Opening the same article twice within 60 seconds uses the memory cache.

---

## 7. `FR-050` Images & Gallery

**Extraction (port of `extract_article_images`):**
- Take all `<img>` from the body HTML.
- Source: `src` → `data-src`; full: `data-zoom-src` → `src`.
- Ignore `data:` URIs, `rounded-full`/`avatar` classes, and images ≤ 96×96.
- Alt `none`/`null`/`image` is treated as empty.
- Caption from the `<figcaption>` after the image (up to `</figure>` or 1,500 chars).
- Anchor = 180 chars of plain text **before** the image.
- Dedupe by absolute URL.

**Markdown splicing (port of `markdown_with_images`):**
- The mirror markdown strips images; images are re-inserted after the anchor paragraph.
- Casefold normalization + remove `* _ \` # >` while keeping a character position map.
- Try anchor lengths 70 → 50 → 35 → 25 → 15; search forward then backward.
- Images with no matching anchor are collected in an `### Images` section.
- `urlMap` replaces remote URLs with local paths when offline.

**Gallery:**
- 2-column grid of all article images.
- Tap → fullscreen viewer with pinch-zoom, caption, save-to-gallery button? **No** (no extra storage permission); only a share-image-link button.
- `1 / N` indicator.

**Offline download:**
- The download sheet has a `Full-size images` switch (default off) → uses `image.fullUrl`; off uses `image.url`.
- Parallel downloads max 6; progress `(done, total)`.
- Filename `{index:03d}-{stem-48}{ext}`; allowed extensions `jpg/jpeg/png/gif/webp/avif/svg`, fallback `.jpg`.
- One failed image does not fail the article; record `partial = true`.
- On completion, write `article.json` + `body.html` + `body.md` with local URLs.

**Acceptance:**
- [ ] Author avatars are excluded from the gallery.
- [ ] Captions appear in the viewer.
- [ ] Offline articles show images from local files.
- [ ] Re-downloading resumes missing images (idempotent per URL).

---

## 8. `FR-060` Reading Progress, TOC & Resume

- Progress is computed from scroll position relative to content height (0–100%).
- Stored per `canonicalUrl` in history, debounced 2 seconds.
- When opening an article from history, offer `Resume from 42%` (action snackbar) — do not auto-scroll, to avoid startling the reader.
- TOC from `article.tableOfContents` (list of `{id,label,level}`); fallback: extract headings from HTML.
- Tap TOC → scroll to the anchor with a 250 ms animation; the sheet closes.
- A thin progress indicator at the top-right of the reader; can be disabled in reading preferences.

**Acceptance:**
- [ ] Progress does not write prefs more than once per 2 seconds.
- [ ] Empty TOC → the button is hidden.
- [ ] Resume only appears when progress is 5–95%.

---

## 9. `FR-070` Quick Search

**Candidate sources:** `items + randomItems + RSS`, dedupe by slug (port of `collect_cards`).

**Algorithm (port of `search_cards`):**
- Query is casefolded and split on whitespace.
- Every token must **start a word** (`(?<!\w)token`) → `rust` does not match `trust`.
- Blob = `title + excerpt + creator + collection + slug`.
- Score per token:
  - `title` +6
  - `creator` +3
  - `collection` +2
  - `excerpt` +1
  - occurrence count in the blob +1 per occurrence
- Sort by score descending; zero-score results are still shown if all tokens match.
- Empty query → no search (the UI shows suggestions/search history).

**UI:**
- Autofocus search field, 250 ms debounce.
- Suggestion chips: `rust`, `design`, `startup`, `ai` (static, replaceable later).
- Result cards show the match reason (`title`, `creator`, etc.) as a small badge.
- Query history is stored (max 10) in prefs.

**Acceptance:**
- [ ] `rust` does not find `trust`.
- [ ] Two tokens in a different order produce the same results.
- [ ] Results are unchanged when RSS fails (silently skipped).

---

## 10. `FR-080` Deep Search (Body Scan)

**Goal:** find words that only appear in article bodies.

**Parameters:**
- `deepLimit = 60` top candidates from quick-search results (if quick is empty, take the first 60 cards).
- Fetch concurrency = 6.
- Per article: `haystack = title + "\n" + markdown` (casefold).
- Must contain **all** tokens.
- Final score = `hits × 2 + quickScore` (if any).
- Union with quick results; quick results are never removed.

**UX:**
- `Quick / Deep / Corpus` mode toggle in SearchScreen.
- Deep shows a `12 / 60` progress bar + the title currently being scanned.
- `Cancel` stops the next batch; partial results are still shown labeled `Partial`.
- Cost warning: "Scanning 60 articles. May take time & data."
- The article cache is reused; failed articles are skipped.

**Acceptance:**
- [ ] Articles without the token in the body do not appear in results.
- [ ] Cancel stops new requests in < 1 second.
- [ ] Quick results remain even if deep fails completely.

---

## 11. `FR-090` Corpus (Medium Discovery & Search)

**Source:** `https://medium.com/sitemap/sitemap.xml` → only `/posts/` entries.

**Cache:**
- Index: 1 hour memory, 12 hours disk.
- Daily sitemaps: 6 hours for today/yesterday; > 2 days is considered immutable.
- Path: `<cacheDir>/fread/corpus/index.xml` & `sitemaps/medium-YYYY-MM-DD.xml`.
- Atomic write.

**Mode A — Discovery (`latest`):**
- Date ranges: 7 days / 30 days / 90 days / All, plus `Custom range` (date picker).
- Walks from the newest day to the oldest, stopping after `limit` (default 40; engine supports 60).
- Does not filter keywords.
- Shows provisional titles from slugs + dates; tap → hydrate 1 article → open the reader.
- `Fetch real titles` action hydrates the top N items (default 0 = off) to replace slug titles.

**Mode B — Corpus search:**
- Query required; at least 1 token.
- Tokens are matched against `slug_text` (slug with `-`/`_` → spaces).
- All tokens must match; score = total occurrences.
- Dedupe URLs; trim when results > 2× `maxResults` (default 4,000).
- Progress: `days done / total`, `URLs scanned`, `hits`, `sitemap errors`.
- A failed sitemap does not stop the scan; it is counted as an error.
- Results sorted by `(-score, url)` then truncated to `maxResults`.
- `Reload index` forces `refresh: true` on the sitemap index (ignoring the 12-hour cache).
- The `All` range shows a confirmation dialog with an estimated day & URL count before scanning.
- **Hydrate** the top 15 hits: fetch the real article, verify all tokens in `title + markdown`, final score = `hitScore + bodyOccurrences + 3 × tokens in title`.
- Hits that fail verification are dropped; if fewer than 3 hydrate successfully, the rest are shown as slug results labeled `Unverified`.
- Result cards show the `Corpus` source, sitemap date, and real author when hydration succeeds.

**Limits:**
- Scanning runs in an isolate; the UI stays at 60 fps.
- At most 1 active scan; starting a new one cancels the old one.
- The "All" date range warns that it may scan tens of thousands of URLs.

**Acceptance:**
- [ ] The index only contains `/posts/` URLs.
- [ ] Historical sitemaps are not re-fetched.
- [ ] Corpus results include articles not present in the feed.
- [ ] Cancelling a scan leaves no `.tmp` files.
- [ ] Hydration never shows cards with non-matching tokens.

---

## 12. `FR-100`–`FR-120` Library

### `FR-100` Favorites
- Toggle from feed cards, the reader, search results, and corpus.
- Stores a **card snapshot** (title, creator, cover, minutes, date, URL) so it still renders offline.
- Stores the full article **only if** the user chooses `Download offline`; favorites without an offline copy still open when online.
- Default order: most recently saved; sort options: title A–Z, newest published, reading time.
- Remove by swipe + undo (5 seconds).
- Favorites are never automatically evicted.

### `FR-110` Offline Copies
- The `Download offline` action runs: fetch article → extract images → download images → write files → mark `offlineReady`.
- Per-article progress: `metadata`, `body`, `images 3/8`, `done`.
- Estimated size computed from HTML+markdown+image bytes.
- If a copy exists and the mirror version changed (`updatedAt`/hash), offer `Update`.
- When offline, unsaved articles show `OFFLINE_MISSING` + a retry button.
- Deleting offline does not delete the favorite; deleting a favorite offers to delete the offline copy too.

### `FR-120` History
- Recorded when an article renders successfully (not when it is requested).
- Fields: `slug`, `title`, `url`, `readAt`, `progress`, `source`, `mirrorId`.
- Duplicate URLs are updated, not appended.
- Max 500 entries; the oldest are removed.
- Can be cleared entirely with confirmation.
- History filters: all / this week / this month.

**Acceptance:**
- [ ] Favorites remain visible after a restart with no network.
- [ ] An offline article with 8 images opens all images from disk.
- [ ] History does not grow when an article fails to open.
- [ ] Removing a favorite + offline copy cleans up the article folder.

---

## 13. `FR-130` Reader Appearance

**5 reading surface themes** (not app themes):

| Mode | Background | Text | Link accent | When |
| :--- | :--- | :--- | :--- | :--- |
| `system` | Follow platform | Follow platform | Lime/olive | Default |
| `light` | `#FAF9F6` | `#1A1A1A` | `#4D7C0F` | Bright daytime |
| `dark` | `#121412` | `#E3E3DF` | `#CCFF80` | Night |
| `sepia` | `#F4ECD8` | `#3B2F2F` | `#7C5A1E` | Long reading |
| `oled` | `#000000` | `#E3E3DF` | `#CCFF80` | Battery saving |

**Reading typography:**

| Option | Font | Notes |
| :--- | :--- | :--- |
| `sans` | Ubuntu | Default, neutral |
| `grotesk` | SpaceGrotesk | Editorial, strong headings |
| `mono` | SpaceMono | Technical, comfortable for code |
| `serif` | Literata | Most comfortable for long reads |

- Size 12–28 sp, step 1, slider with 16 divisions.
- Line-height: 1.4 / 1.6 / 1.8 (default 1.6).
- Alignment: left (default) / justify.
- Max column width 680 px (tablet/desktop).
- The thin progress bar can be disabled.
- Changes apply immediately (preview) and save automatically.
- `Reset to defaults` returns `system / sans / 17 / 1.6 / left`.

**Acceptance:**
- [ ] The `sepia` theme only changes the article area; the bottom nav stays dark.
- [ ] Font size is never outside 12–28 even if prefs are corrupt.
- [ ] The font choice survives a restart.
- [ ] Text/background contrast ≥ 4.5:1 across all themes.

---

## 14. `FR-140` Mirror Preferences

- List of the 5 mirrors with health status, last latency, and last error.
- Choose `Auto` (catalog order) or a specific mirror.
- `Automatic fallback` toggle.
- `Test all` runs a lightweight probe (HEAD/GET home) with an 8 s timeout.
- `Reset health` per mirror / all.
- Honest explanation: third-party mirrors can change or die.

**Acceptance:**
- [ ] The preference applies to the next resolve without a restart.
- [ ] Probing does not block the UI and can be cancelled.
- [ ] A selected but `down` mirror is still tried (with a warning).

---

## 15. `FR-150` Storage & Cache

- Summary: offline article size, images, corpus cache, feed snapshot.
- Default budget 250 MB; slider 100–1000 MB.
- Actions: `Clear corpus cache`, `Delete non-favorite articles`, `Delete all offline copies`, `Clear feed snapshot`.
- Destructive confirmation with item count & size.
- After clearing, show the new size.
- No favorite deletion from this screen.

**Acceptance:**
- [ ] Statistics are accurate after a restart.
- [ ] Clearing the corpus cache does not delete offline articles.
- [ ] Exceeding the budget triggers LRU eviction of non-favorites while the app is idle.

---

## 16. `FR-160` Sharing & Links

- **Share-out** (`share_plus`): share the mirror URL + title, or the original Medium URL (choice in the sheet).
- **Copy link**: canonical Medium URL (default) / mirror URL.
- **Open original**: `url_launcher` to `originalUrl`.
- **Open in mirror**: `url_launcher` to `freediumUrl` (external browser).
- **In-app browser**: article body links and About links open in `InAppBrowserScreen` (`/browser`) with toolbar controls and automatic Medium article interception.
- **Share to fread** (Android & iOS): Android `text/plain` `ACTION_SEND` intent and native iOS `ShareExtension` (`group.id.fread.app` + `ShareMedia-id.fread.app:share`).
- If the shared payload does not contain a valid Medium URL → `Unrecognized link` snackbar; the app stays on the current screen.

**Acceptance:**
- [ ] Share-out does not leak tracking params.
- [ ] Share-in from another app opens the article within < 2 seconds after the app is active (Android & iOS).

---

## 16A. `FR-165` Export & Copy Formats

**Goal:** map `read --format/--save/--frontmatter/--no-images` to useful mobile actions.

**`Export` sheet:**

| Action | Behavior |
| :--- | :--- |
| `Copy Markdown` | Copy `markdown` (with image markers) to the clipboard |
| `Copy Markdown (no images)` | `stripImageHtml(markdown)` |
| `Copy plain text` | `toPlainText(markdown)` |
| `Copy HTML` | Copy the source `html` |
| `Share .md` | Write a temporary `<slug>.md` then `share_plus` |
| `Share .html` | Write a temporary `<slug>.html` then `share_plus` |

**Options:**
- `Include metadata` switch (default off) → adds YAML frontmatter (`title`, `authors`, `published_at`, `original_url`, `mirror`) to Markdown.
- For offline articles, content comes from `body.md`/`body.html`; image URLs stay remote so the file is portable.
- Does not write directly to the Downloads folder (no storage permission); the user picks a destination via the share sheet.

**Acceptance:**
- [ ] Copied Markdown can be re-rendered (headings, lists, code, images).
- [ ] Copied HTML is identical to `ArticleEntity.html`.
- [ ] Filenames are safe (sanitized slug, max 80 chars).
- [ ] Export triggers no network requests when the article is offline.

---

## 17. `FR-170` Resilience & State

Every screen must have 5 explicit states:

| State | Behavior |
| :--- | :--- |
| `loading` | Shimmer skeleton, not a full-screen spinner for the feed |
| `empty` | Illustration/icon + explanation + relevant action |
| `error` | `displayMessage`, `Retry` button, alternative action (switch mirror/offline) |
| `offline` | Banner + cached data; network-dependent actions disabled with a tooltip |
| `loaded` | Content + refresh indicator |

Additional rules:
- Parse errors offer `Open in WebView` and `Report` (copy diagnostics).
- A 429 rate limit shows a 15 s countdown before retry is allowed.
- No modal error dialogs for failures that can retry inline.

---

## 18. `FR-180` About & Support

- App version + build number (`package_info_plus` is **not** used; use `--dart-define`/`AppConfig` constants to keep dependencies lean).
- Author (`@yusriltakeuchi`) & GitHub repository (`github.com/yusriltakeuchi/fread`) rows opening in `InAppBrowserScreen`.
- Data sources & credits: Freedium, Medium sitemap, open-source projects, local fonts.
- Disclaimer: fread does not host content; content belongs to the authors.
- Support dialog: report a bug (GitHub), copy diagnostics (version, selected mirror, health status, last error code — without full article URLs).
- License: **MIT** (`LICENSE`) + library licenses page.

---

## 19. `FR-200` Localization

- ARB template: `app_id.arb` (Gojek-style casual Indonesian, no em dashes), translation: `app_en.arb`.
- Default follows the system locale; fallback `id`.
- Language preference is chosen in Settings via a `FreadSettingRow` that opens a modal bottom sheet (`System` / `Bahasa Indonesia` / `English`) with vector country flags.
- Dates & numbers via `intl` (`DateFormat.yMMMd(locale)`).
- Month names on cards follow the locale, not hardcoded English.
- Parser error messages are never shown raw; they map to ARB keys per `Failure.code`.

---

## 20. `birmehto/Freedium` Parity Matrix

| birmehto feature | Status in fread | fread implementation |
| :--- | :--- | :--- |
| Paste link + Unlock | ✅ | `FR-010`, `UnlockCubit`, shared normalizer |
| Favorites library | ✅ | `FR-100`, `LibraryStore` + prefs |
| Offline copies | ✅ | `FR-110`, `ArticleFileStore` (HTML+MD+images) |
| 5 reader themes | ✅ | `FR-130`, `ReaderThemeMode` |
| Font family & size | ✅ | `FR-130`, 4 local fonts, 12–28 sp |
| 5-source mirror fallback | ✅ | `FR-020`, catalog + health + `attempted` set |
| Mirror health tracking | ✅ | `FR-020`, `MirrorHealthEntity`, session + prefs |
| WebView reader | ✅ | `WebFallbackScreen` (last resort) |
| Share intent (Android & iOS) | ✅ | `ShareIntakeCubit` + `receive_sharing_intent` + native Swift iOS `ShareExtension` |
| Share-out | ✅ | `share_plus` |
| Rate/support dialog | ✅ | `FR-180` |
| Lucide icons | ⚠️ Replaced | Tuner rule: 100% `tabler_icons_plus` |
| Riverpod | ⚠️ Replaced | BLoC/Cubit `SafeCubit` |
| Drift + SQLite | ⚠️ Replaced | JSON prefs + file store (no DB dependency) |
| In-app WebView as primary reader | ⚠️ Replaced | Native HTML render; WebView fallback only |

---

## 21. Out of Scope (v1)

- Accounts, login, cloud sync.
- Comments, highlights, annotations, notes.
- Push notifications / newsletters.
- Text-to-speech.
- AI summaries/translation.
- Saving images to the device gallery (storage permission).
- Non-Medium support (Substack, NYT, etc.).
- Home-screen widgets.

---

## 22. Definition of Done per Feature

A feature is considered done when:

1. An entity/enum + repository contract exists.
2. A datasource + parser implementation exists (if it touches data).
3. A cubit + Freezed state with a generation guard exists.
4. A screen/widget consumes that state.
5. Parser unit tests + cubit tests exist.
6. ID & EN strings exist.
7. Loading/empty/error/offline states exist.
8. This documentation is updated if behavior changes.