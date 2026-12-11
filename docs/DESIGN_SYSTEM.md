# fread — Design System Specification (Fread Reading Telemetry)

**Version:** 1.0.0  
**System Name:** **Fread Reading Telemetry**  
**Philosophy:** Carbon-Olive Quiet Surfaces · Electric Lime Accents · Editorial Reading  
**App Theme Policy:** **Dark-Theme-Only** (no light theme for application chrome)  
**Reading Theme Policy:** 5 reading surfaces (System/Light/Dark/Sepia/OLED) — article area only

> **Brand assets:** the "Open page" mark (paper page, peeled lime corner) and the "Fread" wordmark live in [`brand/`](../brand/BRAND.md) — `logo.svg`, `logo-light.svg`, `mark.svg`, `mark-light.svg`, `app-icon.svg`, plus rendered PNGs for Android/iOS/web. In-app copies ship under `assets/brand/`. `FreadMark`, `FreadLogo`, `FreadWordmark`, and `FreadTagline` adapt automatically to the background (`mark-light.svg` on dark UI surfaces; original `mark.svg` on white/light surfaces such as the white splash screen). The lime accent (`#CCFF80`) is a **dark-surface-only** color; on white/paper surfaces use `#4D7C0F` for text so contrast stays ≥ 4.5:1.

---

## 1. Visual Philosophy

fread is a reading app, not a social feed. Application chrome must feel **calm, precise, and never steal attention** from the text. Lime accents only mark actions and status; the article surface itself may be light or sepia for eye comfort.

### Characteristics
- **Must feel:** Calm · Editorial · Precise · Quickly scannable · High text contrast.
- **Must not feel:** Busy · Neon gaming · Decorative gradients · Excessively stacked cards · A Medium clone.

### Why Dark-Only Chrome?
- Consistent with the `tuner-mobile` baseline and avoids a light→dark transition when moving from feed to article.
- Makes article covers and reader typography the focus.
- There is **no** `AppTheme.light` and **no** app theme switch in Settings.
- Daytime reading needs are met by **reading surface themes** (light/sepia), not by changing the whole app.

> **Key rule:** every color must carry meaning — action (`#A3E635`), link/accent (`#CCFF80`), metadata (`#8C947C`), danger (`#DC2626`), or surface hierarchy (`#0C0E0C` → `#121412` → `#1E201E` → `#383A37`).

---

## 2. Anti-Slop & Material Discipline

1. **NO default Material styling.** Use the `FreadAppBar`, `FreadCard`, `FreadButton`, `FreadFilterChip`, `FreadBadge`, `FreadSearchField`, `FreadNavigationBar`, `FreadEmptyState`, `FreadErrorState`, `FreadLoadingState`, `FreadSnackBar`, `FreadBottomSheet` primitives.
2. **Strict Zero-Gradient.** `LinearGradient`, `RadialGradient`, `SweepGradient` are forbidden on backgrounds, cards, buttons, badges, and placeholder covers.
3. **Zero blur/glassmorphism.** Use solid surfaces + a hairline border `#242822`. Exception: scrim overlay in the image viewer (`#000000` 80%).
4. **One accent per screen.** Do not stack lime on more than one primary CTA.
5. **No decorative elevation.** Cards use a 1px border; shadows only for sheets/dialogs.
6. **100% Tabler icons.** Material `Icons.*` are forbidden.
7. **Text is never placed over an image without a scrim.** Feed covers use a gradient overlay? **No** — use a solid scrim `#0C0E0C` at 55% only in the text area, or move the text below the image.
8. **Telemetry numbers are always mono.** Unlocked count, reading minutes, search scores, cache size, mirror latency.
9. **No decorative button icons (Anti-Slop).** Labeled CTA buttons (`FreadButton`, `TextButton`) are **text-only by default** — do not attach decorative trailing/leading arrows (`arrowRight`), `sparkles`, or icons that merely repeat the button label (`search` on "Search", `download` on "Download", `refresh` on "Retry"). Use icons only for icon-only actions (`IconButton`), list/sheet rows (`FreadSheetAction`, `FreadSettingRow`), or inline loading spinners.
10. **100% responsive sizing (`flutter_screenutil`).** Never use raw unscaled numbers for UI spacing, font sizes, radii, or icon sizes — use `Space.w/h`, `AppSetting.setWidth/setHeight/setFontSize/setRadius`, `AppSpacing.*W/*H`, `AppRadius.*Radius`, and dynamic `AppTypography.*` getters. Clamp interactive hit targets to `>= 44.0` dp. Keep `AppConfig.readerMaxWidth` (`640`) unscaled for optimal tablet/landscape line measure.
11. **Always load assets via FlutterGen (`Assets.*`).** Never hardcode raw `'assets/...'` path strings or indexed path lists in `lib/` or `test/`. Always import `package:fread/gen/assets.gen.dart` and call generated accessors (`Assets.illustrations.onboardingUnlock.image(...)`, `Assets.brand.markLight.svg(...)`, `Assets.licenses.oFLSpaceGrotesk`, `.provider()`, `.path`). Re-run `dart run build_runner build` whenever adding or renaming assets.

---

## 3. Color System (`AppColors`)

Same tokens as `tuner-mobile` for cross-product consistency.

```dart
class AppColors {
  const AppColors._();

  // Surfaces
  static const Color background = Color(0xFF0C0E0C);
  static const Color backgroundSecondary = Color(0xFF121412);
  static const Color surface = Color(0xFF121412);
  static const Color surfaceSecondary = Color(0xFF121412);
  static const Color surfaceContainer = Color(0xFF1E201E);
  static const Color surfaceElevated = Color(0xFF1E201E);
  static const Color surfaceBright = Color(0xFF383A37);

  // Accents
  static const Color primary = Color(0xFFCCFF80);
  static const Color primaryContainer = Color(0xFFA3E635);
  static const Color primaryPressed = Color(0xFF8FCC29);
  static const Color primaryText = Color(0xFFCCFF80);
  static const Color primarySurface = Color(0xFF1E201E);
  static const Color secondary = Color(0xFFFFB95F);
  static const Color secondaryContainer = Color(0xFFEE9800);
  static const Color tertiary = Color(0xFFE7B6F3);

  // Semantic
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFDC2626);
  static const Color errorContainer = Color(0xFF93000A);
  static const Color info = Color(0xFF7DD3FC);

  // Text & border
  static const Color textPrimary = Color(0xFFE3E3DF);
  static const Color textSecondary = Color(0xFF9CA196);
  static const Color textTertiary = Color(0xFF8C947C);
  static const Color textOnPrimary = Color(0xFF0C0E0C);
  static const Color outline = Color(0xFF8C947C);
  static const Color border = Color(0xFF242822);
  static const Color borderStrong = Color(0xFF383A37);
  static const Color divider = Color(0xFF1E201E);

  // Overlay (viewer/images only)
  static const Color scrim = Color(0xCC000000);
  static const Color overlayPill = Color(0xB30C0E0C);
}
```

### Usage Rules

| Token | Used for |
| :--- | :--- |
| `primaryContainer` `#A3E635` | `Open` CTA, active tab, selected filter chip, download button, TOC FAB |
| `primary` `#CCFF80` | Text links, accent icons, "Ready" status, unlocked count |
| `secondary` `#FFB95F` | `degraded` status, partial warnings, `Unverified` badge |
| `tertiary` `#E7B6F3` | Neutral info (corpus mode, cache HIT) |
| `error` `#DC2626` | Delete, `down` mirror, fatal error |
| `textTertiary` `#8C947C` | Mono metadata, mirror host, timestamps |
| `border` `#242822` | All cards, dividers, dock |

---

## 4. Reading Surfaces (5 Reading Themes)

Reading themes wrap **only** `FreadReaderSurface`, not `MaterialApp`.

```dart
class ReaderPalette {
  const ReaderPalette({
    required this.background,
    required this.textPrimary,
    required this.textSecondary,
    required this.link,
    required this.divider,
    required this.codeBackground,
    required this.selection,
  });
  // ...
}
```

| Token | System | Light | Dark | Sepia | OLED |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `background` | platform | `#FAF9F6` | `#121412` | `#F4ECD8` | `#000000` |
| `textPrimary` | platform | `#1A1A1A` | `#E3E3DF` | `#3B2F2F` | `#E3E3DF` |
| `textSecondary` | platform | `#5C5C5C` | `#9CA196` | `#6B5A4A` | `#9CA196` |
| `link` | platform | `#4D7C0F` | `#CCFF80` | `#7C5A1E` | `#CCFF80` |
| `divider` | platform | `#E7E3DA` | `#242822` | `#DCCFB8` | `#1E201E` |
| `codeBackground` | platform | `#F0EDE5` | `#1E201E` | `#EADFC8` | `#121412` |
| `selection` | platform | `#D9F99D` | `#A3E63533` | `#D9C9A3` | `#A3E63533` |

**System** maps `MediaQuery.platformBrightness` to Light/Dark. A system mode change while an article is open applies immediately.

Rules:
- Metadata (author, date) uses `textSecondary`, not lime, so it does not compete with the content.
- Links inside articles use `link` color without underline (`text-decoration: none`) for clean prose.
- Blockquotes use a 3px left border in `link` at 40% opacity (solid color, not a gradient).
- Code blocks use `SpaceMono` 13 sp, padding 12, radius 8.

---

## 5. Typography

### 5.1 Tri-Font + Serif

| Role | Family | Token | Size | Usage |
| :--- | :--- | :--- | :--- | :--- |
| Display | SpaceGrotesk 700 | `display` | 30 | Onboarding wordmark, article title |
| Headline | SpaceGrotesk 600 | `headline` | 23–24 | Screen titles |
| Title | SpaceGrotesk 600 | `title` | 17 | Card titles, section titles |
| Subtitle | SpaceGrotesk 500 | `subtitle` | 14.5 | Article subtitles, card labels |
| Label | SpaceGrotesk 500 | `label` | 13.5 | Buttons, chips, tabs |
| Body | Ubuntu 400 | `body` | 14 | Descriptions, UI paragraphs |
| Body secondary | Ubuntu 400 | `bodySecondary` | 13 | Excerpts, hints |
| Caption | Ubuntu 400 | `caption` | 11.5 | Badges, helper text |
| Mono | SpaceMono 400 | `mono` | 11.5 | Metadata, scores, sizes, latency |
| Mono small | SpaceMono 400 | `monoSmall` | 10.5 | Eyebrows, timestamps, versions |
| Reader | user choice | `reader` | 12–28 | Article content |

### 5.2 Reader Typography

| Option | Family | Characteristics |
| :--- | :--- | :--- |
| Sans | Ubuntu | Neutral, default |
| Grotesk | SpaceGrotesk | Editorial, strong headings |
| Mono | SpaceMono | Technical, comfortable for code |
| Serif | Literata | Most comfortable for long reads |

- Default: Sans, 17 sp, line-height 1.6, left-aligned.
- Max column width **680 px**; horizontal margin at least 20.
- Paragraphs: 16 spacing between paragraphs; H2 24 sp / H3 20 sp with 28 top margin.
- Images: full column width, radius 8, caption 12 sp `textSecondary` below.
- No drop caps, no multi-column.

### 5.3 Text Rules

- Article titles max 3 lines on cards (ellipsis).
- Excerpts max 2 lines.
- Creator name on one line + `·` + minutes + `·` + date, all mono 11.5.
- Do not use ALL CAPS except mono eyebrow labels.
- Do not use letter-spacing on reading text.

---

## 6. Responsive Scaling, Spacing, Radius, Elevation

Root initialization in `lib/app.dart` wraps `ScreenUtilInit` inside `OrientationBuilder` (`375×812` portrait / `812×375` landscape, `minTextAdapt: true`, `splitScreenMode: true`) with a memoized `RouterConfig`.

Centralized responsive helpers live in `lib/core/design_system/app_setting.dart` (re-exported by `app_spacing.dart`) so `lib/config/app_config.dart` remains pure Dart:
- `Space.w(double)` / `Space.h(double)` — scaled `SizedBox` gaps.
- `AppSetting.setWidth`, `setHeight`, `setFontSize` (`.sp`), `setRadius` (`.r`), plus device/viewport breakpoint helpers (`isTablet`, `isMobile`, `isSmallPhone`, etc.).
- `AppTypography.*` exposes **dynamic getters** (not `const TextStyle`) scaled via `AppSetting.setFontSize(...)`. Reader body/heading typography scales proportionally from `AppSetting.setFontSize(prefs.fontSize)` through pure `FreadReaderScale`.

```dart
abstract final class AppSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 40;
  static const double screenHorizontal = 16;
  static const double sectionGap = 20;
  static const double componentGap = 12;

  // Responsive getters: xxsW..xxxlW, xxsH..xxxlH, screenHorizontalW,
  // sectionGapH, componentGapH, screenPadding, screenPaddingAll, cardPadding, sectionPadding
}

abstract final class AppRadius {
  static const double xs = 6;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 14;
  static const double xl = 16;
  static const double pill = 999;

  // Responsive getters: xsRadius, smallRadius, mediumRadius, largeRadius, xlRadius, pillRadius
}
```

- 4-point grid; all base tokens in multiples of 4, scaled via `AppSetting` / `AppSpacing`.
- Feed card: `AppRadius.largeRadius` (`14.r`), padding `AppSpacing.mdW` (`16.w`), `border`.
- Card cover: `AppRadius.sm` (`8.r`) inside the card, scaled thumbnail (`84.w × 64.h`, compact `64.w × 48.h`).
- Primary button: height `setHeight(48).clamp(44.0, 56.0)`, `AppRadius.mediumRadius` (`12.r`).
- Chip (`FreadChipButton`): height `setHeight(34).clamp(32.0, 40.0)`, `AppRadius.pillRadius`, horizontal padding `14.w`.
- Navigation bar (`FreadNavigationBar`): docked 4-tab bar with concave center `+` notch, height `setHeight(62).clamp(56.0, 68.0)` + `54.w` circular center button.
- Sheet: top radius `20.r`, handle `32.w × 4.h`.

Elevation: `AppShadows.elevated` (`blurRadius: 24.r`, `offset: (0, 8.h)`, `rgba(0,0,0,.35)`) only for sheets/dialogs/center FAB; cards do not use shadows.

---

## 7. Icon System (`tabler_icons_plus`)

| Context | Icon |
| :--- | :--- |
| Feed tab | `home` / `homeFilled` |
| Search tab | `search` |
| Library tab | `bookmark` / `bookmarkFilled` |
| Settings tab | `settings` / `settingsFilled` |
| Unlock | `link` |
| Paste | `clipboard` |
| Clear | `x` |
| Filter | `filter` |
| Trending | `flame` |
| This week | `calendarWeek` |
| Long reads | `clockHour4` |
| Favorite | `heart` / `heartFilled` |
| Offline | `download` / `cloudOff` |
| History | `history` |
| Share | `share3` |
| Open original | `externalLink` |
| TOC | `list` |
| Theme | `palette` |
| Font | `typography` |
| Mirror | `server` |
| Storage | `database` |
| Error | `alertTriangle` |
| Empty | `inbox` |
| Success | `circleCheck` |

Sizes: 16 (inline), 20 (buttons), 24 (nav), 28 (empty states). Color follows text tokens; active action icons use `primaryContainer` or `primary`.

---

## 8. Component Library (`lib/presentation/widgets/`)

| Component | Responsibility |
| :--- | :--- |
| `FreadMark` / `FreadLogo` | Background-adaptive brand mark & rounded-square logo (`FreadBrandVariant.auto`/`onLight`/`onDark` → `mark.svg` on white/light, `mark-light.svg` on dark) |
| `FreadWordmark` / `FreadTagline` | Background-adaptive `fread.` wordmark and mono tagline (`#0C0E0C`/`#4D7C0F` on white, `#E3E3DF`/`#CCFF80` on dark) |
| `FreadArticleCard` | Cover, title, excerpt, creator, minutes, date, favorite/offline state |
| `FreadResultCard` | Search result card + corpus/verified/match badge + mono score |
| `FreadButton` | `primary`, `secondary`, `text`, `danger` variants; loading state; **text-only by default** (no decorative arrows or redundant icons) |
| `FreadChipButton` | Pill-shaped selectable chip (`34.h` clamped); selected state uses `primaryContainer` |
| `FreadBadge` | Small pill badge: `Offline`, `Corpus`, `Verified`, `Unverified`, storage size |
| `FreadSearchField` | Search input with icon, clear, submit |
| `FreadTextField` | URL input with inline validation + paste/clear suffix |
| `FreadSegmentedControl` | Search modes, library tabs, line-height & alignment selectors |
| `FreadNavigationBar` | Docked 4-tab bar with sculpted concave center `+` unlock notch |
| `FreadSectionHeader` | Uppercase mono section header + optional trailing widget |
| `FreadEmptyState` | Storyset illustration (`Assets.illustrations.*`) or fallback icon, title, description, optional action |
| `FreadErrorState` | Storyset error illustration (`Assets.illustrations.errorState` default), `displayMessage`, retry, optional secondary/tertiary actions |
| `FreadLoadingState` | Shimmer skeleton cards for feed/search/article |
| `showFreadSnackBar` | Floating snackbar with `UniqueKey()` (Hero-safe), `persist: false` (always auto-hides even with action buttons), returns `ScaffoldFeatureController` for screen-exit cleanup |
| `showFreadSheet` / `showFreadCustomSheet` | Modal bottom sheet with responsive handle, title, `FreadSheetAction` rows |
| `showFreadConfirm` | Destructive/standard confirmation dialog |
| `FreadGroup` / `FreadSettingRow` | Settings section card + hairline-separated rows |
| `FreadHtmlBody` / `FreadImage` / `FreadAvatar` | Article HTML renderer (`FreadReaderScale` + code copy blocks), cached/offline images, author avatar |
| `ReaderThemeSwatchRow` / `ReaderFontPickerRow` | Shared 5-theme swatch row & 4-font picker used in quick sheet & Reader Appearance |
| `FreadStatusDot` | Mirror status dot + label |

Component rules:
- No ad-hoc `Container`s with hardcoded colors in screens; use components/tokens.
- Every component accepts a `Semantics` label for icon actions.
- No component calls a cubit; they receive data + callbacks.

---

## 9. `AppTheme.dark` Assembly

```dart
abstract final class AppTheme {
  static ThemeData get dark {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.dark,
    ).copyWith(
      primary: AppColors.primaryContainer,
      onPrimary: AppColors.textOnPrimary,
      surface: AppColors.surface,
      error: AppColors.error,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: scheme,
      fontFamily: 'Ubuntu',
      dividerColor: AppColors.divider,
      splashFactory: InkSparkle.splashFactory,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        foregroundColor: AppColors.textPrimary,
      ),
      textTheme: AppTypography.textTheme,
      snackBarTheme: ...,
      bottomSheetTheme: ...,
      dialogTheme: ...,
    );
  }
}
```

- `MaterialApp.router` **always** uses `theme: AppTheme.dark`, `themeMode: ThemeMode.dark`.
- No `ThemeMode.system` for application chrome.
- Root `FreadApp` applies dark `AnnotatedRegion<SystemUiOverlayStyle>` (light status/nav icons, transparent status bar). **Exception:** `SplashScreen` uses a solid white (`#FFFFFF`) background with dark system overlay icons so the original dark-ink `mark.svg` appears seamlessly from the white native Android/iOS launch screen.

---

## 10. Screen Blueprints

### 10.1 Feed
```
[ 16 ] fread wordmark            ● Ready
[ 16 ] pill: 41.2k unlocked
[ 16 ] ┌─ Unlock card ─────────────┐
       │ Read a Medium article      │
       │ [ medium.com/...        ]  │
       │ Paste  Clear        [Open] │
       └────────────────────────────┘
[ 16 ] (Latest) Trending  Week  Long
[ 12 ] ┌─ Article card ────────────┐
       │ [cover 16:9]               │
       │ Two-line article title     │
       │ Author · 7 min · Mar 14    │
       └────────────────────────────┘
```

### 10.2 Reader
```
[←]                          [♡] [⋯]
      ┌──────────────────────────────┐
      │ cover (optional)             │
      │ ARTICLE TITLE                │
      │ Subtitle                     │
      │ Author · 7 min · 14 Mar      │
      │ [Free] [Offline]             │
      │ [Download] [Share] [Original]│
      │ ──────────────────────────── │
      │ Article paragraph ...        │
      │                              │
      │ [image]                      │
      │ Image caption                │
      └──────────────────────────────┘
```

### 10.3 Search
```
[ Search articles...              x ]
[ Quick ][ Deep ][ Corpus ]
(7d) (30d) (90d) (All)      [Explore]
──────────────────────────────────────
Result title                    98
Author · 6 min           [headline]
```

### 10.4 Library
```
Library                 12 · 4 · 38
[ Favorites ][ Offline ][ History ]
Sort: Recently saved ▾
──────────────────────────────────────
[cover] Favorite title          [↓]
        Author · 7 min
```

### 10.5 Settings
```
fread · v1.0.0
● Mirror: Freedium (Ready)
──────────────────────────────
READING
  Reading theme             Dark ›
  Font                      Sans ›
  Size                      17 ›
SOURCE
  Primary mirror            Auto ›
  Automatic fallback        [on]
STORAGE
  Cache                     42 MB ›
GENERAL
  Language                  ID ›
ABOUT
  Version 1.0.0             ›
```

---

## 11. Accessibility

- Minimum touch target **44×44**.
- Primary text contrast ≥ **4.5:1**; metadata ≥ 3:1 for large text.
- Reader font follows the slider, not the system `textScaler` (except System mode).
- All action icons have `Semantics(label:)`; images have `semanticLabel` from alt/caption.
- Logical focus order; search field autofocus when the tab opens (can be disabled).
- No information conveyed by color alone: mirror status always has a text label.
- Animations max 250 ms; respect `MediaQuery.disableAnimations`.

---

## 12. Do / Don't

| ✅ Do | ❌ Don't |
| :--- | :--- |
| Use one lime CTA per screen | Stack lime buttons in header + card + dock |
| Show metadata in mono | Show all metadata at body size |
| Let article text be the star | Add a gradient behind titles |
| Use hairline borders for cards | Use heavy shadows on every card |
| Show mirror status with a label | Show an unlabeled colored dot |
| Use `FreadEmptyState` with an action | Leave a blank white screen |
| Respect the user's chosen reading theme | Force dark inside articles |
| Keep CTA buttons clean & text-only | Add decorative `arrowRight`/`sparkles` or redundant icons on labeled buttons |
| Scale UI via `AppSetting`, `Space`, `AppSpacing`, `AppRadius`, `AppTypography` | Hardcode raw unscaled pixel sizes in widgets or screens |
| Match brand mark variant to surface (`mark-light.svg` on dark, `mark.svg` on white) | Place the dark-ink `mark.svg` directly on a dark `#0C0E0C` background |
| Load all images, SVGs, and license files via `Assets.*` (`flutter_gen`) | Hardcode raw `'assets/...'` strings or index into manual asset path lists |