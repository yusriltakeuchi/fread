# fread — Screen Inventory

**Version:** 1.0.0  
**Total Screens:** 16 (15 leaf `@RoutePage()` + 1 shell `MainScreen`)  
**Theme:** Dark-Theme-Only (`AppTheme.dark` — Fread Reading Telemetry)  
**Navigation:** AutoRoute 11 (`AutoTabsScaffold` for 4 tabs)

---

## 1. Navigation Structure

```
App Launch
  │
  ├── SplashScreen (/)
  │     ├── onboardingDone == false ──► OnboardingScreen
  │     └── onboardingDone == true  ──► MainScreen
  │           └── valid cold share ───► ArticleScreen (direct)
  │
  ├── OnboardingScreen (/onboarding)
  │     └── Done / Skip ──► MainScreen
  │
  └── MainScreen (/main) — AutoTabsScaffold (4 tabs)
        ├── Tab 1: FeedScreen      (/main/feed)
        ├── Tab 2: SearchScreen    (/main/search)
        ├── Tab 3: LibraryScreen   (/main/library)
        └── Tab 4: SettingsScreen  (/main/settings)

Stack routes (pushed above tabs):
  ├── ArticleScreen            (/article)
  │     ├── ImageGalleryScreen (/article/gallery)
  │     ├── InAppBrowserScreen (/browser)
  │     └── WebFallbackScreen  (/article/web)
  ├── CorpusLatestScreen       (/search/corpus)
  ├── ReaderAppearanceScreen   (/settings/reader)
  ├── MirrorSettingsScreen     (/settings/mirrors)
  ├── StorageSettingsScreen    (/settings/storage)
  └── AboutScreen              (/settings/about)
```

> **`ScaffoldMessenger` isolation:** every tab wraps its `Scaffold` in its own `ScaffoldMessenger` so `FreadSnackBar` does not trigger Hero-tag conflicts across tabs (tuner pattern).

---

## 2. Route Registry

| # | Screen | Route | Arguments | Cubit | Purpose |
| :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | `SplashScreen` | `SplashRoute` | — | `AppSettingsCubit`, `MirrorCubit` | Restore prefs, health, cold share, route selection |
| 2 | `OnboardingScreen` | `OnboardingRoute` | — | `AppSettingsCubit` | 3 concept slides + start |
| 3 | `MainScreen` | `MainRoute` | — | — | 4-tab shell + share banner |
| 4 | `FeedScreen` | `FeedRoute` | — | `FeedCubit`, `UnlockCubit` | Unlock form, filters, feed |
| 5 | `SearchScreen` | `SearchRoute` | — | `SearchCubit`, `CorpusCubit` | Quick/deep/corpus search |
| 6 | `LibraryScreen` | `LibraryRoute` | — | `LibraryCubit` | Favorites/offline/history |
| 7 | `SettingsScreen` | `SettingsRoute` | — | `AppSettingsCubit`, `ReaderSettingsCubit`, `MirrorCubit` | Settings groups |
| 8 | `ArticleScreen` | `ArticleRoute` | `ArticleRouteArgs` | `ArticleCubit`, `LibraryCubit`, `ReaderSettingsCubit` | Reader |
| 9 | `ImageGalleryScreen` | `ImageGalleryRoute` | `ImageGalleryRouteArgs` | — | Article image gallery |
| 10 | `InAppBrowserScreen` | `InAppBrowserRoute` | `InAppBrowserPageArgs` | — | In-app browser for article links with automatic Medium article interception |
| 11 | `WebFallbackScreen` | `WebFallbackRoute` | `WebFallbackPageArgs` | `ArticleCubit` (optional) | Last-resort WebView |
| 12 | `CorpusLatestScreen` | `CorpusLatestRoute` | `CorpusLatestPageArgs` | `CorpusCubit` | Sitemap discovery |
| 13 | `ReaderAppearanceScreen` | `ReaderAppearanceRoute` | — | `ReaderSettingsCubit` | Reading theme/font/size |
| 14 | `MirrorSettingsScreen` | `MirrorSettingsRoute` | — | `MirrorCubit` | Mirror preferences & health |
| 15 | `StorageSettingsScreen` | `StorageSettingsRoute` | — | `AppSettingsCubit`, `LibraryCubit` | Cache & offline |
| 16 | `AboutScreen` | `AboutRoute` | — | — | Version, credits, support |

### Route Arguments

```dart
class ArticlePageArgs {
  const ArticlePageArgs({
    required this.target,          // Medium URL, mirror URL, or slug
    this.card,                     // snapshot for instant render
    this.offlineOnly = false,
    this.mirrorId,
    this.source = ArticleSource.unknown,
    this.resumeProgress,
    this.autoDownload = false,
  });
}

class InAppBrowserPageArgs {
  const InAppBrowserPageArgs({
    required this.url,
    this.title,
    this.interceptMediumArticles = true,
  });
}

class WebFallbackPageArgs {
  const WebFallbackPageArgs({required this.url, this.title});
}

class ImageGalleryPageArgs {
  const ImageGalleryPageArgs({
    required this.images,
    this.initialIndex = 0,
    this.baseUrl,
  });
}

class CorpusLatestPageArgs {
  const CorpusLatestPageArgs({this.days = 7, this.limit = 40});
}
```

---

## 3. Bottom Navigation

| Tab | Label | Icon (Tabler) | Route |
| :-: | :--- | :--- | :--- |
| 1 | Feed | `TablerIcons.home` / `homeFilled` | `FeedRoute` |
| 2 | Search | `TablerIcons.search` | `SearchRoute` |
| 3 | Library | `TablerIcons.bookmark` / `bookmarkFilled` | `LibraryRoute` |
| 4 | Settings | `TablerIcons.settings` / `settingsFilled` | `SettingsRoute` |

Rules:
- Floating dock (pill) with a hairline border; no gradients or blur.
- Labels are always visible (not icon-only).
- Small numeric badge on Library when offline downloads are active.
- No "Profile/Account" tab because fread has no accounts.

---

## 4. Screen Details

### 4.1 `SplashScreen` (`/`)

**Purpose:** prepare the app without waiting for the network.

**Layout:** solid white (`#FFFFFF`) background with dark status/navigation bar icons (`AnnotatedRegion<SystemUiOverlayStyle>`, matching the white native Android/iOS launch screens) + original dark-ink `FreadMark` (`assets/brand/mark.svg`) + dark `FreadWordmark` + `#4D7C0F` `FreadTagline`.

**Behavior:**
1. Load `AppSettingsEntity` & `ReaderPreferencesEntity`.
2. Restore `MirrorHealthEntity`; if empty, status is `unknown`.
3. Check for a cold share intent (Android).
4. Show for at least 350 ms (avoid flashing).
5. Routing:
   - valid share + `autoOpenSharedUrl` → `ArticleRoute(target)`.
   - `onboardingDone == false` → `OnboardingRoute`.
   - otherwise → `MainRoute`.
6. **Does not** wait for feed/health fetches; that is the destination screen's job.

**State:** loading → navigate / fatal error (corrupt prefs still proceed with defaults).

---

### 4.2 `OnboardingScreen` (`/onboarding`)

**Layout:**
- Header: light `FreadMark` (`mark-light.svg`) + `FreadWordmark` + `Skip` text button.
- `PageView` with 3 pages, pill dot indicator, precached Storyset-style transparent PNG illustrations via FlutterGen (`Assets.illustrations.onboardingUnlock`, `Assets.illustrations.onboardingReading`, `Assets.illustrations.onboardingOffline`).
- Portrait: centered 4:3 Storyset illustration above grotesk display title and Ubuntu description (scrollable when needed). Landscape: balanced 2-column row (illustration left, copy right).
- Footer: progress dots + clean text-only `Next` / `Start` lime button (no decorative arrow icon).

**Content:**
1. "Read without a paywall" — paste a Medium link, fread picks a mirror.
2. "Read calmly" — no ads, adjustable reading theme.
3. "Save & read offline" — favorites and offline copies persist.

**Action:** `Skip`/`Start` → set `onboardingDone`, push replacement `MainRoute`.

**Rules:** no permission prompts; share-in is only briefly explained on page 1 (Android).

---

### 4.3 `MainScreen` (`/main`)

**Structure:**
```
AutoTabsScaffold
├── FeedTab      → ScaffoldMessenger(Scaffold(FeedScreen))
├── SearchTab    → ScaffoldMessenger(Scaffold(SearchScreen))
├── LibraryTab   → ScaffoldMessenger(Scaffold(LibraryScreen))
└── SettingsTab  → ScaffoldMessenger(Scaffold(SettingsScreen))
+ FreadNavigationBar (docked 4-tab bar with concave center `+` unlock notch)
+ ShareBanner (optional, above the dock)
```

**Hot-share behavior:**
- `ShareIntakeCubit` listens for `incomingUrl`.
- If the active tab is not Feed → show a `Link shared · Open` banner.
- If `autoOpenSharedUrl` → push `ArticleRoute` immediately.
- After handling → `consume()`.

---

### 4.4 `FeedScreen` (`/main/feed`)

**Purpose:** primary entry point — unlock + feed.

**Layout (top → bottom):**
1. **Header**: `fread` wordmark, `N unlocked` pill (mono), mirror status indicator (dot + name).
2. **Unlock card** (`FreadCard`):
   - Title "Read a Medium article".
   - `FreadTextField` URL (hint `medium.com/@author/title`).
   - Action row: `Paste`, `Clear`, `Open` button.
   - Inline validation message.
3. **Filter chips**: Latest · Trending · This week · Long reads.
4. **Banner** (conditional): stale snapshot / offline mode / backend error.
5. **Card list** (`FreadArticleCard`) + infinite scroll.
6. **Pull-to-refresh**.
7. **Empty state** when the filter yields nothing.

**State:**
| State | UI |
| :--- | :--- |
| initial loading | 5 skeleton cards |
| loaded | list + unlocked pill |
| empty | icon + "No articles for this filter" |
| error | message + `Retry` + `Switch mirror` |
| offline | last snapshot + `Offline mode` banner |

**Actions:**
- Tap card → `ArticleRoute(target: card.url, card: card, source: card.source)`.
- Long-press → sheet: Favorite, Download offline, Share.
- Change filter → no fetch (unless the snapshot is stale).
- Refresh → re-fetch + update timestamp.

**Widgets:** `FeedHeader`, `UnlockCard`, `FeedFilterBar`, `FeedList`, `OfflineBanner`.

---

### 4.5 `SearchScreen` (`/main/search`)

**Layout:**
1. Search input row: `FreadSearchField` + clear button; in **Deep** and **Corpus** modes, the primary `Search` button sits inline beside the field at matching `48.h` height.
2. **Segmented mode**: `Quick` · `Deep` · `Corpus`.
3. Mode context panel:
   - **Quick**: no panel; hint "Search titles, authors, collections, summaries."
   - **Deep**: quiet single-line hint ("Scans the top 60 articles for every keyword.").
   - **Corpus**: single consolidated bordered surface card containing timeframe chips (`7 days` · `30 days` · `90 days` · `All` · `Custom`), a hairline divider, and an action footer (`Explore latest` → `CorpusLatestRoute` + `Reload index` icon button).
4. **Progress panel** (deep/corpus, compact padding): bar, `12/60`, `1.2k URLs`, `Cancel` button.
5. **Results**: `FreadResultCard` with match badge & mono score.
6. **Search history** (when the query is empty): last 10 chips + clear.

**State:** `idle / running / completed(results) / cancelled(partial) / failed`.

**Rules:**
- 250 ms debounce for quick; deep/corpus only on submit.
- Switching modes does not clear the query.
- Tap result → `ArticleRoute`.
- Empty results → empty state + suggestion to loosen keywords.

---

### 4.6 `LibraryScreen` (`/main/library`)

**Layout:**
1. "Library" header + mono summary: `12 favorites · 4 offline · 38 history`.
2. **Segmented**: `Favorites` · `Offline` · `History`.
3. Control row: sort dropdown (favorites only), `Clear all` (history).
4. Lists:
   - **Favorites**: card with offline badge when present; swipe left → remove + undo.
   - **Offline**: card + size + download date; tap → open offline.
   - **History**: card + progress bar + relative time; tap → open with resume prompt.
5. Empty state per tab.

**State:** loading → loaded/empty; error only if the file store cannot be read.

**Actions:**
- Tap → `ArticleRoute` (offlineOnly according to tab).
- Download/remove offline from the sheet.
- Remove favorite → brief confirmation + undo.
- History: clear all with a confirmation dialog.

---

### 4.7 `SettingsScreen` (`/main/settings`)

**Layout:** grouped rows without elevated cards (tuner style), uppercase mono labels.

| Group | Row | Action |
| :--- | :--- | :--- |
| **Identity** | `fread`, version, compact mirror status | tap mirror → `MirrorSettingsRoute` |
| **Reading** | Reading theme (value), Font (value), Size (value) | → `ReaderAppearanceRoute` |
| **Source** | Primary mirror (`Auto`/name), Automatic fallback (switch) | → `MirrorSettingsRoute` |
| **Storage** | Cache size, budget | → `StorageSettingsRoute` |
| **General** | Language (`FreadSettingRow` with flag preview → bottom sheet: System / Bahasa Indonesia / English with vector flags), Auto-open shared links (switch, Android & iOS) | immediate |
| **About** | Version, Credits, Support, Licenses | → `AboutRoute` / dialog |

**Rules:**
- Switches write prefs immediately; no save button.
- No destructive rows here (moved to Storage).
- No app light/dark theme toggle.

---

### 4.8 `ArticleScreen` (`/article`)

**Purpose:** read an article without distractions.

**Structure:**
```
Scaffold
├── FreadAppBar
│     ├── Back
│     ├── Favorite (toggle)
│     └── More (sheet: offline, share, export, copy, open original, mirror, appearance)
├── ReadingProgress (optional, 2px)
└── ScrollView
      ├── Cover image (if any)
      ├── Title (grotesk, 28–34)
      ├── Subtitle
      ├── Meta row: author · date · minutes · Free badge
      ├── Action row: Download · Share · Open original
      ├── Divider
      ├── HTML body (active reading theme)
      ├── Image blocks + captions
      ├── Inline TOC (optional, if > 3 headings)
      └── Footer: "Source: mirror X · cache HIT" + original link
```

**State:**
| State | UI |
| :--- | :--- |
| loading | title + paragraph skeleton |
| loaded | content |
| error + hasOffline | open offline automatically |
| error + canFallback | `Try another mirror` button |
| error + canWeb | `Open in WebView` button |
| offline | `Offline copy` banner + no network actions |

**Behavior:**
- If `card` is available, render the header instantly before the body finishes.
- Progress saved with a 2-second debounce; resume SnackBar auto-hides (`persist: false`, 5 s) and closes automatically on screen `dispose()`.
- Tap image → `ImageGalleryRoute`.
- Article body links render without underline (`text-decoration: none`): `#heading` jumps in-page; Medium article links (including mirror-wrapped and custom-domain Medium hex-ID articles via `UrlNormalizer.isMediumArticleUrl`) push a new `ArticleRoute`; other HTTP(S) links open in `InAppBrowserRoute` (`/browser`); non-HTTP schemes fall back to `url_launcher`.
- Pull-to-refresh only when online.
- `More` → `FreadBottomSheet`.

**Offline download:**
- Sheet → `Download offline` → progress in the app bar (circle) → success/failure snackbar.
- If a copy already exists → `Update copy`.

---

### 4.9 `ImageGalleryScreen` (`/article/gallery`)

**Layout:**
- Full black background (OLED-friendly), horizontal `PageView`.
- `InteractiveViewer` (pinch 1×–4×).
- Mono counter `2 / 8` at the top.
- Caption below (if any).
- Actions: close, share image link, open in browser.

**Rules:** does not save to the device gallery (no storage permission).

---

### 4.10 `InAppBrowserScreen` (`/browser`)

**Purpose:** open external links tapped inside articles (or About links) without leaving fread, while automatically redirecting Medium article links back into the native reader.

**Layout:**
- Top app bar: close button, page title + host with HTTPS lock indicator, and linear load progress bar.
- `WebViewWidget` body + inline error state (`FreadErrorState`) with retry & open-in-browser fallback.
- Bottom navigation toolbar: Back, Forward, Reload/Stop, Share URL, and Open in external browser.

**Behavior:**
- Handles system back (`PopScope`) by navigating back inside WebView history before popping the route.
- When `interceptMediumArticles` is `true`, intercepts `NavigationRequest`s matching `UrlNormalizer.isMediumArticleUrl`:
  - Immediate redirects (e.g. `link.medium.com` → Medium article before page completes) **replace** `InAppBrowserRoute` with `ArticleRoute`.
  - Subsequent in-page taps to Medium articles **push** `ArticleRoute` on top so the user can return to the browser page.

---

### 4.11 `WebFallbackScreen` (`/article/web`)

**Purpose:** last resort when the native parser/mirror fails.

**Layout:** `WebViewWidget` + progress bar + app bar (title, refresh, open browser).

**Behavior:**
- Load the mirror URL (not the raw Medium URL, so the paywall stays bypassed).
- Only mirror hosts are allowed; navigation to another host → offer to open the browser.
- Does not inject JS that reads user data.
- If the article is available offline → show `Read offline copy` first.
- Disclaimer: "Fallback mode. Rendering follows the mirror."

---

### 4.12 `CorpusLatestScreen` (`/search/corpus`)

**Purpose:** discover recent Medium articles from the sitemap.

**Layout:**
1. Range chips: `7 days` · `30 days` · `90 days` · `All`.
2. Mono info: `40 articles · 2 sitemaps`.
3. Linear progress while loading sitemaps.
4. Result list (title from slug, date, open button).
5. `Load more`.

**Behavior:**
- Uses `CorpusCubit.latest(since, limit)`.
- Tap item → hydrate article → `ArticleRoute`; show row-level loading during hydration.
- Hydration failure → offer `Open via WebView`.
- No keyword search on this screen (return to the Search tab for that).

---

### 4.13 `ReaderAppearanceScreen` (`/settings/reader`)

**Layout:**
1. **Preview card** with 2 sample paragraphs, updating live with settings.
2. **Theme**: 5 swatch cards (System/Light/Dark/Sepia/OLED) with a selected border.
3. **Font**: 4 options (Sans/Grotesk/Mono/Serif) shown in their own typefaces.
4. **Size**: slider 12–28 + mono value.
5. **Line height**: segmented 1.4 / 1.6 / 1.8.
6. **Alignment**: segmented Left / Justify.
7. **Progress bar**: switch.
8. `Reset to defaults`.

**Rules:** every change is saved and applied to the preview immediately; no save button.

---

### 4.14 `MirrorSettingsScreen` (`/settings/mirrors`)

**Layout:**
1. Radio `Auto (catalog order)` + 5 mirrors.
2. Each row: name, mono host, status badge, latency, last error (tooltip).
3. `Automatic fallback` switch.
4. `Test all` button + per-row progress.
5. `Reset health` (per row via overflow + all).

**Rules:**
- Selecting a mirror writes prefs immediately and calls `MirrorResolver.setPreferred`.
- `down` mirrors remain selectable; show a warning.
- Test-all does not block; results update the health state.

---

### 4.15 `StorageSettingsScreen` (`/settings/storage`)

**Layout:**
1. Summary card: total, offline articles, images, corpus, feed snapshot.
2. Budget bar with a 100–1000 MB slider.
3. Action rows:
   - `Clear corpus cache` (size)
   - `Delete non-favorite articles` (count)
   - `Delete all offline copies`
   - `Clear feed snapshot`
4. Note: favorites are never deleted from here.

**Rules:** every destructive action uses `FreadDialog` with counts & sizes; refresh statistics afterwards.

---

### 4.16 `AboutScreen` (`/settings/about`)

**Layout:**
1. Wordmark + tagline + version/build pill.
2. Short description & content disclaimer.
3. Credits: Freedium, Medium sitemap, open-source projects, fonts.
4. Rows: **Author** (`@yusriltakeuchi` → `https://github.com/yusriltakeuchi`), **GitHub** (`github.com/yusriltakeuchi/fread`), `Support`, `Copy diagnostics`, `Licenses` (MIT license + OSS licenses). Author & GitHub links open inside `InAppBrowserRoute`.
5. Support dialog (GitHub issues / contact).

**Rules:** diagnostics must not contain full article URLs; hashes/slugs only.

---

## 5. State Matrix per Screen

| Screen | loading | empty | error | offline | loaded |
| :--- | :-: | :-: | :-: | :-: | :-: |
| Splash | ✓ | — | ✓ (fatal) | — | → navigate |
| Onboarding | — | — | — | — | ✓ |
| Feed | ✓ | ✓ | ✓ | ✓ | ✓ |
| Search | ✓ | ✓ | ✓ | ✓ (quick cache) | ✓ |
| CorpusLatest | ✓ | ✓ | ✓ | ✓ (cache) | ✓ |
| Article | ✓ | — | ✓ | ✓ | ✓ |
| Gallery | ✓ (image) | ✓ | ✓ | ✓ | ✓ |
| InAppBrowser | ✓ | — | ✓ | — | ✓ |
| WebFallback | ✓ | — | ✓ | — | ✓ |
| Library | ✓ | ✓ | ✓ | ✓ | ✓ |
| Settings | — | — | — | — | ✓ |
| ReaderAppearance | — | — | — | — | ✓ |
| MirrorSettings | ✓ (probe) | — | ✓ | — | ✓ |
| StorageSettings | ✓ | — | ✓ | — | ✓ |
| About | — | — | — | — | ✓ |

---

## 6. General Navigation Rules

1. **Back** always returns to the originating tab; tab state is preserved (`AutomaticKeepAliveClientMixin` if needed).
2. **Pushing an article** does not close the tab; returning restores the feed scroll position.
3. **Snackbars** must not appear on other tabs (messenger isolation).
4. **Deep link/share** must not stack two `ArticleScreen`s for the same URL; if already open, just update.
5. **Offline** disables network actions with a tooltip rather than hiding buttons.
6. **Confirmation dialogs** only for destructive actions; network errors are inline + retry.
7. **No** login, profile, or account-settings screens.