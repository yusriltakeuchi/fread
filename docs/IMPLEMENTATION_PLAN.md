# fread — Implementation Plan (Post-Documentation)

**Version:** 1.0.0  
**Status:** **v1.0.0 released (MIT)** — 142 tests, 0 analyzer issues, 16 screens, Android & iOS share-in, signed release APKs & `ad-hoc` iOS IPA published on GitHub Releases.  
**Goal:** an executable work sequence after the documents are approved, with clear gates.

---

## 0. Current Status (2026-12-11)

| Check | Result |
| :--- | :--- |
| `flutter analyze` | 0 errors, 0 warnings, 0 infos |
| Test suite | 142 tests across parsing, infrastructure, cubits, widgets & theme |
| Flavors & CI | `main_dev.dart`, `main_staging.dart`, `main_prod.dart`, `Makefile`, `.github/workflows/ci.yml` |
| Package / Bundle ID | Unified `id.fread.app` (`id.fread.app.ShareExtension` on iOS) |
| Android release | Signed universal APK (71.7 MB) + split APKs (25.6–29.1 MB: armeabi-v7a, arm64-v8a, x86_64) + ProGuard + cleartext disabled |
| iOS release | Signed `ad-hoc` IPA (14.1 MB, `make ipa-prod`) + `app-store` export target (`make ipa-appstore`), iOS 15.0+, native Swift `ShareExtension` |
| GitHub Release | `v1.0.0` published with universal APK, 3 split APKs, `ad-hoc` IPA, and `SHA256SUMS.txt` |
| Runtime smoke test | onboarding, feed, reader, in-app browser, Android & iOS share-in, offline download, library, settings, appearance, mirror probe, storage |

The phase gates below remain the acceptance criteria and the manual checklist is the release sign-off list.

---

## 1. Execution Principles

1. **Parsers first, UI last.** All data must be proven correct through fixture tests before screens are built.
2. **One phase = one gate.** Do not proceed until the gate passes.
3. **No new dependencies** without updating [ENVIRONMENT.md](ENVIRONMENT.md).
4. **Every new behavior** must have an entry in [FEATURES.md](FEATURES.md) and a test.
5. **No `print`**, no hardcoded URLs in widgets, no parsing in the UI.

---

## 2. Phases & Gates

### Phase 0 — Project Bootstrap

**Deliverables:**
- `pubspec.yaml` matching the blueprint.
- Fonts & assets placed in `assets/`.
- `lib/config/app_config.dart`, `env_config.dart`.
- `lib/core/design_system/*` + `AppTheme.dark`.
- `lib/l10n/app_id.arb`, `app_en.arb`, `l10n.yaml`.
- `lib/injection/injector.dart` (skeleton).
- `lib/routing/router.dart` + empty splash/main shell.
- `analysis_options.yaml`, `build.yaml`, Makefile, CI.
- `main_dev.dart` runs an empty dark-themed app.

**Gate:**
- [x] `flutter analyze` clean.
- [x] `dart run build_runner build` succeeds.
- [x] App renders a 4-tab `MainScreen`.
- [x] No font/asset errors.

---

### Phase 1 — Parsing Core (Most Critical)

**Deliverables:**
- `core/parsing/devalue_parser.dart`
- `core/parsing/svelte_payload.dart`
- `core/parsing/url_normalizer.dart`
- `core/parsing/text_utils.dart`, `markdown_utils.dart`
- `core/parsing/feed_parser.dart`
- `core/parsing/rss_parser.dart`
- `core/parsing/article_parser.dart`
- `core/parsing/image_extractor.dart`
- `core/parsing/markdown_image_splicer.dart`
- `core/parsing/search_ranker.dart`
- `core/parsing/slug_utils.dart`
- `core/parsing/sitemap_parser.dart`
- Fixtures in `test/fixtures/` (copied from `../freedium/tests/fixtures`).
- Test vectors from [PARSER_SPEC.md](PARSER_SPEC.md).

**Gate:**
- [x] All §13 test vectors pass.
- [x] Home fixture → at least 1 card + `unlockedCount`.
- [x] Article fixture → markdown, HTML, authors, TOC, images.
- [x] Splicing places images according to anchors.
- [x] URL test vectors §2.5 pass 100%.
- [x] No parser imports Flutter/Dio.

**Relative estimate:** 35% of total effort.

---

### Phase 2 — Data Layer & Cache

**Deliverables:**
- `core/networks/api_client.dart`, `error_handler.dart`, `result_handler.dart`.
- `core/storage/app_preferences.dart`, `article_file_store.dart`, `corpus_cache_store.dart`, `library_store.dart`.
- `core/utils/worker_pool.dart`, `hash_utils.dart`, `date_utils.dart`, `log_utils.dart`.
- Complete Freezed entities + generated code.
- Repository contracts + implementations:
  - `FeedRepositoryImpl`
  - `ArticleRepositoryImpl`
  - `SearchRepositoryImpl`
  - `CorpusRepositoryImpl`
  - `LibraryRepositoryImpl`
  - `MirrorRepositoryImpl`
  - `SettingsRepositoryImpl`
- All DataSources.
- Registered DI.

**Gate:**
- [x] DataSource/ApiClient tests with mocked Dio adapter pass.
- [x] Error mapping for 429/5xx/404/timeout matches [API_INTEGRATION.md](API_INTEGRATION.md).
- [x] Feed memory/disk cache proven (including stale-promotion prevention).
- [x] Atomic write & corpus cache proven.
- [x] `ArticleFileStore` can write & read articles + images.
- [x] No entity imports infrastructure.

---

### Phase 3 — MVP: Unlock, Feed, Reader

**Deliverables:**
- `UnlockCubit` + `FeedCubit` + `ArticleCubit`.
- `FeedScreen`, `ArticleScreen`, `WebFallbackScreen`.
- Components: `FreadArticleCard`, `FreadSearchField`, `FreadButton`, `FreadBadge`, `FreadEmptyState`, `FreadErrorState`, `FreadLoadingState`.
- Splash + MainScreen + bottom nav.
- Android share-in (`ShareIntakeCubit`).
- Reader HTML render + images + TOC + progress.

**Gate:**
- [ ] Paste a Medium URL → article opens in < 4 s (normal network).
- [ ] Share from browser → article opens.
- [ ] Feed filters work without re-requesting.
- [ ] 404/parse errors show WebView/other-mirror actions.
- [ ] Articles can be read offline **if** already downloaded (no library UI yet).
- [ ] Golden tests for card & dark reader.

---

### Phase 4 — Search & Corpus

**Deliverables:**
- `SearchCubit` (quick/deep), `CorpusCubit` (scan/latest/hydrate).
- `SearchScreen`, `CorpusLatestScreen`.
- Progress + cancel + throttle.
- Isolates for scanning & large parses.
- Index/sitemap cache.
- `FreadResultCard`, `FreadSegmentedControl`, date chips.

**Gate:**
- [ ] Quick search test vectors §13.4 pass.
- [ ] Deep search cancels in < 1 s and keeps partial results.
- [ ] Corpus scan of 7 days completes in < 60 s on a normal network (no hydrate).
- [ ] Historical sitemaps are not re-fetched (file mtime test).
- [ ] Hydrate replaces slug titles & verifies tokens.
- [ ] UI stays at 60 fps during scan (profile mode).

---

### Phase 5 — Library, Offline, History

**Deliverables:**
- `LibraryCubit`.
- `LibraryScreen` (3 tabs).
- Favorite toggle on all cards/reader.
- Offline download + progress + partial + update.
- History + resume progress.
- LRU eviction + budget.

**Gate:**
- [ ] Favorites survive restart & airplane mode.
- [ ] Offline article with 8 images opens all images from disk.
- [ ] Removing a favorite + offline copy cleans up the folder.
- [ ] History does not grow on failure.
- [ ] Budget overflow evicts non-favorites, not favorites.

---

### Phase 6 — Settings, Themes, Mirrors, Export

**Deliverables:**
- `ReaderSettingsCubit`, `AppSettingsCubit`, `MirrorCubit`.
- `SettingsScreen`, `ReaderAppearanceScreen`, `MirrorSettingsScreen`, `StorageSettingsScreen`, `AboutScreen`.
- 5 reading themes + 4 fonts + size/line-height/alignment.
- Mirror probe + persisted health.
- Export sheet (Markdown/text/HTML) + share-out.
- Complete ID/EN localization.

**Gate:**
- [x] All 5 themes pass WCAG AA contrast (≥ 4.5:1) & widget render checks.
- [x] Font size clamped to 12–28.
- [x] Mirror preference applies immediately.
- [x] `Test all` does not block the UI.
- [x] Exported Markdown re-renders correctly.
- [x] Every string has ID & EN.

---

### Phase 7 — Hardening & Release

**Deliverables:**
- Accessibility (Semantics, tap targets, contrast).
- Performance pass (startup, feed scroll, large-article reader).
- Error/empty/offline audit of every screen.
- Test coverage ≥ 70% for `core/parsing` & `domain`, ≥ 50% overall.
- Documentation updated (actual behavior vs. docs).
- Android (APK/AAB) & iOS release builds.
- Simple privacy policy (no data collection).

**Gate:**
- [ ] `flutter analyze` 0 issues.
- [ ] All tests pass.
- [ ] No crashes across the 20 manual scenarios (checklist below).
- [ ] Startup < 2.5 s on a mid-range device.
- [ ] Release APK < 25 MB.

---

## 3. Suggested PR Order

| PR | Contents | Phase |
| :-: | :--- | :-: |
| 1 | Bootstrap pubspec, fonts, theme, l10n, CI | 0 |
| 2 | Devalue parser + test vectors | 1 |
| 3 | Svelte payload + URL normalizer + text utils | 1 |
| 4 | Feed + RSS parser + fixtures | 1 |
| 5 | Article parser + image extractor | 1 |
| 6 | Markdown splicer + search ranker + slug/sitemap | 1 |
| 7 | ApiClient + Failure + worker pool | 2 |
| 8 | Freezed entities + repository contracts | 2 |
| 9 | Feed/Article datasource + cache | 2 |
| 10 | Search/Corpus datasource + file store | 2 |
| 11 | Feed + Unlock + Reader UI | 3 |
| 12 | Share intent + WebView fallback | 3 |
| 13 | Search UI + deep search | 4 |
| 14 | Corpus UI + isolate scan | 4 |
| 15 | Library + offline + history | 5 |
| 16 | Settings + reader themes + mirror | 6 |
| 17 | Export + share-out + about | 6 |
| 18 | Hardening + release | 7 |

Every PR must: include tests, pass `flutter analyze`, and not add dependencies without updating the docs.

---

## 4. Manual Checklist — 20 Scenarios

1. First cold start → onboarding.
2. Second cold start → feed.
3. Paste a valid Medium URL.
4. Paste a URL with `utm_*` & fragment.
5. Paste `mailto:` → rejected.
6. Share from Chrome → article.
7. Share text without a URL → snackbar.
8. Feed filter Trending.
9. Feed filter This week.
10. Feed filter Long reads.
11. Refresh feed while offline.
12. Open a long article (> 15 min read).
13. Tap image → gallery → pinch zoom.
14. Download offline → airplane mode → open.
15. Favorite → restart → open.
16. History → resume at 42%.
17. Quick search `rust async`.
18. Deep search + cancel.
19. Corpus 30 days + hydrate.
20. Switch to Sepia theme + Serif font + size 24.

---

## 5. Execution Risks & Mitigation

| Risk | Early Signal | Mitigation |
| :--- | :--- | :--- |
| Parser does not match real fixtures | Feed test fails | Capture live HTML, compare, add fallbacks |
| Mirror blocks user-agent | 403/429 | Lower frequency, cache, show a clear message |
| Isolate slows scanning | Isolate startup > 1 s | Batch 2,000, pool of 4, measure |
| Offline images grow large | Cache > budget | Downsample, 15 MB cap, eviction |
| HTML renderer lacks support | Tags do not render | WebView fallback, custom styling |
| iOS share intent | App Group signing mismatch | Pure-Swift `ShareExtension` (`group.id.fread.app`) sharing `DEVELOPMENT_TEAM` with `Runner` |
| Serif font uncomfortable | Feedback | Default stays Sans; Serif optional |

---

## 6. Project Definition of Done

- [x] Every feature `FR-001`–`FR-200` in [FEATURES.md](FEATURES.md) is implemented or marked out-of-scope.
- [x] Every endpoint & error in [API_INTEGRATION.md](API_INTEGRATION.md) is covered by tests.
- [x] Every algorithm in [PARSER_SPEC.md](PARSER_SPEC.md) has test vectors.
- [x] Every screen in [SCREEN_INVENTORY.md](SCREEN_INVENTORY.md) exists and has 5 states.
- [x] Design system applied with no hardcoded colors in screens.
- [x] Root README & docs updated to match the implementation.
- [x] Android & iOS release builds available (signed universal + split Android APKs and signed `ad-hoc` iOS IPA published in `v1.0.0`).