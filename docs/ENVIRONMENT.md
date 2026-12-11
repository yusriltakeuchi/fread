# fread — Libraries, Environment & Build Configuration

**Version:** 1.0.0  
**Build System:** Flutter + Makefile + `--dart-define`  
**SDK:** `^3.12.2` (aligned with `tuner-mobile`)  
**Library Baseline:** `tuner-mobile/pubspec.yaml` + reading-domain additions

---

## 1. `pubspec.yaml` Blueprint

```yaml
name: fread
description: "A quiet, paywall-free Medium reader."
publish_to: "none"
version: 1.0.0+1

environment:
  sdk: ^3.12.2

dependencies:
  flutter:
    sdk: flutter
  flutter_localizations:
    sdk: flutter

  # Dependency Injection
  get_it: ^8.0.3

  # State Management
  bloc: ^8.1.4
  flutter_bloc: ^8.1.6
  equatable: ^2.0.7

  # Immutable Models
  freezed_annotation: ^3.1.0
  json_annotation: ^4.9.0

  # Functional Programming
  dartz: ^0.10.1

  # HTTP Client
  dio: ^5.8.0+1
  dio_smart_retry: ^7.0.1

  # Routing
  auto_route: ^11.0.0

  # Storage
  shared_preferences: ^2.5.3
  path_provider: ^2.1.5

  # UI
  flutter_screenutil: ^5.9.3
  cached_network_image: ^3.4.1
  flutter_cache_manager: ^3.4.1
  flutter_svg: ^2.3.0
  tabler_icons_plus: ^3.53.0
  shimmer: ^3.0.0

  # Article & Data
  flutter_widget_from_html_core: ^0.16.0
  webview_flutter: ^4.14.1
  html: ^0.15.5
  xml: ^6.5.0

  # Sharing & Links
  share_plus: ^13.3.1
  receive_sharing_intent: ^1.9.0
  url_launcher: ^6.3.3

  # Utilities
  intl: ^0.20.2
  logger: ^2.5.0
  crypto: ^3.0.6

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0
  json_serializable: ^6.9.4
  freezed: ^3.2.3
  build_runner: ^2.10.4
  auto_route_generator: ^10.4.0
  flutter_gen_runner: ^5.15.0
  mocktail: ^1.0.4

flutter_gen:
  output: lib/gen/
  line_length: 80
  integrations:
    flutter_svg: true

flutter:
  generate: true
  uses-material-design: true

  assets:
    - assets/brand/
    - assets/illustrations/

  fonts:
    - family: SpaceGrotesk
      fonts:
        - asset: assets/fonts/SpaceGrotesk-Regular.ttf
          weight: 400
        - asset: assets/fonts/SpaceGrotesk-Medium.ttf
          weight: 500
        - asset: assets/fonts/SpaceGrotesk-SemiBold.ttf
          weight: 600
        - asset: assets/fonts/SpaceGrotesk-Bold.ttf
          weight: 700
    - family: Ubuntu
      fonts:
        - asset: assets/fonts/Ubuntu-Regular.ttf
          weight: 400
        - asset: assets/fonts/Ubuntu-Medium.ttf
          weight: 500
        - asset: assets/fonts/Ubuntu-Bold.ttf
          weight: 700
    - family: SpaceMono
      fonts:
        - asset: assets/fonts/SpaceMono-Regular.ttf
          weight: 400
        - asset: assets/fonts/SpaceMono-Bold.ttf
          weight: 700
    - family: Literata
      fonts:
        - asset: assets/fonts/Literata-Regular.ttf
          weight: 400
        - asset: assets/fonts/Literata-Italic.ttf
          weight: 400
          style: italic
        - asset: assets/fonts/Literata-SemiBold.ttf
          weight: 600
```

### 1.1 Changes vs. `tuner-mobile`

| Action | Package | Reason |
| :--- | :--- | :--- |
| **Removed** | `media_kit*` | No video |
| **Removed** | `image_picker` | No avatar upload |
| **Removed** | `firebase_core` | No analytics/push |
| **Removed** | `google_sign_in*`, `sign_in_with_apple` | No accounts |
| **Removed** | `flutter_secure_storage` | No tokens |
| **Added** | `flutter_widget_from_html_core` | Native HTML article rendering |
| **Added** | `webview_flutter` | Fallback for non-native mirrors |
| **Added** | `html` | Parse HTML fragments (images, text) |
| **Added** | `xml` | Parse RSS & sitemaps |
| **Added** | `share_plus` | Share-out |
| **Added** | `receive_sharing_intent` | Android & iOS share-in |
| **Added** | `url_launcher` | Open original/browser |
| **Added asset** | Literata | Reader serif font |

### 1.2 Version Notes

- All core versions **follow tuner** to keep behavior & APIs consistent.
- `webview_flutter ^4.14.1` requires Android `minSdk 21` and iOS 12+ (app targets iOS 15.0+).
- `receive_sharing_intent ^1.9.0` powers share-in on **both Android** (`ACTION_SEND` intent filter) **and iOS** (native pure-Swift `ShareExtension` target via App Group `group.id.fread.app` + URL scheme `ShareMedia-id.fread.app` + `SceneDelegate.swift` URL forwarding).
- `flutter_widget_from_html_core` is chosen because it is pure Dart (works offline and is testable), with no WebView.
- If `pub` cannot resolve versions, run `flutter pub upgrade --major-versions` **only** for the conflicting packages, and record the change in this document.

---

## 2. Flavors & Entry Points

```
lib/main_dev.dart       → Flavor.dev,   AppEnv.dev
lib/main_staging.dart   → Flavor.staging, AppEnv.staging
lib/main_prod.dart      → Flavor.prod,  AppEnv.prod
```

```dart
Future<void> main() => bootstrap(Flavor.dev);
```

`bootstrap.dart`:
1. `WidgetsFlutterBinding.ensureInitialized()`
2. `runZonedGuarded`
3. `FlutterError.onError` → logger
4. `configureDependencies()`
5. `SystemChrome.setSystemUIOverlayStyle` (transparent status bar, light icons)
6. `runApp(const FreadApp())`

### `EnvConfig` (`lib/config/env_config.dart`)

```dart
enum Flavor { dev, staging, prod }

abstract final class EnvConfig {
  static const String appEnv =
      String.fromEnvironment('APP_ENV', defaultValue: 'dev');

  static const String mirrorBaseUrl = String.fromEnvironment(
    'MIRROR_BASE_URL',
    defaultValue: 'https://freedium-mirror.cfd',
  );

  static const int connectTimeoutMs =
      int.fromEnvironment('CONNECT_TIMEOUT_MS', defaultValue: 10000);
  static const int receiveTimeoutMs =
      int.fromEnvironment('RECEIVE_TIMEOUT_MS', defaultValue: 30000);
  static const int corpusTimeoutMs =
      int.fromEnvironment('CORPUS_TIMEOUT_MS', defaultValue: 60000);

  static const int cacheBudgetMb =
      int.fromEnvironment('CACHE_BUDGET_MB', defaultValue: 250);
  static const bool enableCorpus =
      bool.fromEnvironment('ENABLE_CORPUS', defaultValue: true);
  static const bool enableWebFallback =
      bool.fromEnvironment('ENABLE_WEB_FALLBACK', defaultValue: true);
  static const bool verboseLogs =
      bool.fromEnvironment('VERBOSE_LOGS', defaultValue: false);

  static String get version =>
      const String.fromEnvironment('APP_VERSION', defaultValue: '1.0.0');
}
```

Example run:

```bash
flutter run --flavor dev -t lib/main_dev.dart \
  --dart-define=APP_ENV=dev \
  --dart-define=VERBOSE_LOGS=true
```

---

## 3. Makefile

```makefile
make setup          # Install deps + generate l10n & Freezed/AutoRoute/FlutterGen code
make l10n           # Run flutter gen-l10n
make gen            # Run flutter gen-l10n + build_runner
make gen-watch      # Watch build_runner
make run / run-dev  # Run dev entrypoint (auto-detects Android --flavor vs iOS)
make run-staging    # Run staging entrypoint
make run-prod       # Run prod entrypoint in release mode
make run-android    # Run dev flavor explicitly on Android
make run-ios        # Run dev entrypoint explicitly on iOS
make analyze        # Run flutter analyze
make format         # Format lib/ and test/
make test           # Run all tests (with loopback NO_PROXY guard)
make test-cov       # Run all tests with coverage
make test-parser    # Run parser tests only (test/parsing)
make apk-prod       # Build split-per-ABI release APKs for prod flavor (alias: build-android)
make apk-universal  # Build single universal release APK for prod flavor
make ipa-prod       # Build ad-hoc signed release IPA for direct iOS install (alias: build-ios)
make ipa-appstore   # Build App Store Connect release IPA
make clean          # flutter clean && flutter pub get
```

> Note: Android defines `dev`, `staging`, and `prod` product flavors in `android/app/build.gradle.kts` (application ID `id.fread.app`, with `.dev`/`.staging` suffixes for non-prod). iOS uses `Runner.xcscheme` without `--flavor`, so `make run-*` auto-detects the target platform.

---

## 4. Code Generation

### `build.yaml`

```yaml
targets:
  $default:
    builders:
      json_serializable:
        options:
          explicit_to_json: true
          field_rename: snake
          create_to_json: true
          include_if_null: false
```

### `l10n.yaml`

```yaml
arb-dir: lib/l10n
template-arb-file: app_id.arb
output-localization-file: app_localizations.dart
output-class: AppLocalizations
nullable-getter: false
```

### Required command after changing models/routes/assets

```bash
dart run build_runner build --delete-conflicting-outputs
```

Generated files are **never** edited manually: `*.freezed.dart`, `*.g.dart`, `router.gr.dart`, `lib/gen/**`, `app_localizations*.dart`.

---

## 5. Platform Configuration

### 5.1 Android (`android/app/src/main/AndroidManifest.xml`)

```xml
<uses-permission android:name="android.permission.INTERNET" />

<application
    android:label="fread"
    android:usesCleartextTraffic="false"
    android:icon="@mipmap/ic_launcher">

  <activity
      android:name=".MainActivity"
      android:exported="true"
      android:launchMode="singleTop"
      android:theme="@style/LaunchTheme">

    <intent-filter>
      <action android:name="android.intent.action.MAIN" />
      <category android:name="android.intent.category.LAUNCHER" />
    </intent-filter>

    <!-- Share-in: text/links from other apps -->
    <intent-filter>
      <action android:name="android.intent.action.SEND" />
      <category android:name="android.intent.category.DEFAULT" />
      <data android:mimeType="text/plain" />
    </intent-filter>
  </activity>
</application>
```

- Package / Application ID: `id.fread.app` (`id.fread.app.dev` / `id.fread.app.staging` for non-prod flavors).
- `minSdk 21`, `compileSdk 37` (`receive_sharing_intent` requires SDK 37), `targetSdk` follows the latest Flutter.
- No storage/camera/location permissions.
- `launchMode="singleTop"` so a hot share does not create a new instance.
- Release signing: reads `android/key.properties` pointing to `android/app/key.jks` (both gitignored; falls back cleanly to debug signing when absent in CI/fork builds).
- Release shrinking: minify + shrink resources enabled with `android/app/proguard-rules.pro` (includes `-dontwarn com.google.android.play.core.**` for Flutter's deferred components stub under R8).

### 5.2 iOS (`ios/Runner/` & `ios/ShareExtension/`)

- Unified Bundle Identifiers: `id.fread.app` (`Runner`), `id.fread.app.ShareExtension` (`ShareExtension`), `id.fread.app.RunnerTests` (`RunnerTests`).
- Minimum deployment target: **iOS 15.0** across `Runner`, `ShareExtension`, and CocoaPods (`Podfile`).
- `NSAppTransportSecurity` default (HTTPS only; the primary mirror is HTTPS).
- **Native Share Extension (`ios/ShareExtension/`)**:
  - Pure Swift (`ShareViewController.swift`, zero CocoaPods / no FlutterEngine embedded) registered for `public.url`, `public.plain-text`, and `public.text`.
  - Shared App Group `group.id.fread.app` declared in both `ios/Runner/Runner.entitlements` and `ios/ShareExtension/ShareExtension.entitlements` (`CUSTOM_GROUP_ID = group.id.fread.app` in `project.pbxproj`).
  - Encodes shared URLs/text into `UserDefaults(suiteName: "group.id.fread.app")` under `ShareKey` (wire-compatible with `receive_sharing_intent`) and opens `ShareMedia-$(PRODUCT_BUNDLE_IDENTIFIER):share`.
  - `ios/Runner/SceneDelegate.swift` forwards both cold-launch (`scene(_:willConnectTo:options:)`) and warm (`scene(_:openURLContexts:)`) URLs to `AppDelegate.application(_:open:options:)`.
- **IPA Export**:
  - `make ipa-prod` exports an **`ad-hoc`** IPA (`--export-method ad-hoc`) so registered test devices and sideload tools can install it directly without hitting `0xe800801f` (App Store Connect profile error).
  - `make ipa-appstore` exports an **`app-store`** IPA for TestFlight / App Store Connect uploads.
- Asset fonts are registered automatically via `pubspec.yaml` (Flutter); no `UIAppFonts` needed.

> **Toolchain note:** on some Xcode 27 / Flutter 3.44 combinations, `flutter build ios --simulator` requests `arm64 x86_64` but copies an arm64-only engine slice, then reports `Flutter.framework does not contain architectures "arm64 x86_64"`. Physical device and `flutter build ipa --release` archives build cleanly.

### 5.3 Web / Desktop

- Primary targets: Android & iOS.
- `macos`/`windows`/`linux`/`web` remain from `flutter create` but are **not** tested in v1.
- `dart:io` (file store, `receive_sharing_intent`) makes web incompatible; do not enable web builds until a storage abstraction exists.

---

## 6. Assets & Fonts

| Asset | Path | Notes |
| :--- | :--- | :--- |
| SpaceGrotesk | `assets/fonts/SpaceGrotesk-*.ttf` | Same as tuner |
| Ubuntu | `assets/fonts/Ubuntu-*.ttf` | UI body |
| SpaceMono | `assets/fonts/SpaceMono-*.ttf` | Telemetry |
| Literata | `assets/fonts/Literata-*.ttf` | Reader serif (OFL) |
| Brand | `assets/brand/` | `mark.svg` (original), `mark-light.svg` (for dark surfaces), `logo.svg`, `logo-light.svg`, `app-icon.svg`, `app-icon.png` |
| Illustrations | `assets/illustrations/` | Unified Storyset transparent PNG pack (`onboarding_unlock/reading/offline` 960×720; `empty_feed/search/favorites/offline/history` & `error_state` 720×540) — loaded strictly via `Assets.illustrations.*` |
| Repo marketing | `brand/readme-banner.png`, `docs/screenshots/` | README editorial banner (`2400×1120`) and app screenshots (not bundled in mobile binaries) |

Rules:
- All fonts are **local**; no runtime fetch (avoids Google Fonts network calls & privacy concerns).
- Ship font license files in `assets/licenses/` and show them in `AboutScreen`.
- Total font asset size target < 1.5 MB.
- **Asset references MUST use FlutterGen (`lib/gen/assets.gen.dart`)**: import `package:fread/gen/assets.gen.dart` and reference `Assets.illustrations.*`, `Assets.brand.*`, `Assets.licenses.*` (`.image(...)`, `.svg(...)`, `.provider()`, `.path`). Raw `'assets/...'` path strings in Dart code are forbidden.
- After adding, removing, or renaming any file under `assets/`, run `dart run build_runner build` (or `make gen`) so `lib/gen/assets.gen.dart` stays in sync. `flutter_gen_runner` is configured in `pubspec.yaml` with `integrations: flutter_svg: true`.

---

## 7. Testing

```bash
flutter test
flutter test test/core/parsing/devalue_parser_test.dart
flutter test --coverage
```

Fixtures:

```
test/
├── fixtures/
│   ├── home.html
│   ├── article.html
│   ├── rss.xml
│   ├── sitemap_index.xml
│   ├── sitemap_day.xml
│   └── image_body.html
├── core/parsing/
├── infrastructure/
├── bloc/
└── helpers/
```

Rules:
- Fixtures are copied from `../freedium/tests/fixtures` to preserve parity.
- Never make network requests in unit tests.
- `mocktail` for Dio/file store; no additional `http_mock_adapter` needed.
- Wrap all widget tests with `ScreenUtilInit(designSize: const Size(375, 812), minTextAdapt: true, splitScreenMode: true, ...)` and verify key widgets across multiple viewports (`320×568`, `375×812`, `430×932`, `812×375`).
- Reader golden tests: 5 themes × 2 font sizes.

---

## 8. CI (Planned)

```yaml
# .github/workflows/ci.yml
name: ci
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.47.9'
          channel: stable
          cache: true
      - run: flutter pub get
      - run: flutter gen-l10n
      - run: dart run build_runner build --delete-conflicting-outputs
      - run: >
          git diff --exit-code --
          'lib/**/*.freezed.dart'
          'lib/**/*.g.dart'
          'lib/**/*.gr.dart'
          'lib/l10n/app_localizations_en.dart'
          'lib/l10n/app_localizations_id.dart'
      - run: flutter analyze
      - run: flutter test
```

Merge gates:
1. `flutter analyze` with no errors.
2. All tests pass.
3. No generated files left uncommitted (run `gen` then check `git diff --exit-code`).
4. No `print` in `lib/` (use `logger`).

---

## 9. Local Setup Checklist

- [ ] Flutter SDK ≥ 3.38 (Dart ≥ 3.12).
- [ ] `flutter doctor` clean for Android/iOS.
- [ ] `flutter pub get`.
- [ ] Copy fonts into `assets/fonts/` (SpaceGrotesk, Ubuntu, SpaceMono, Literata).
- [ ] Copy Python fixtures into `test/fixtures/`.
- [ ] `dart run build_runner build --delete-conflicting-outputs`.
- [ ] `flutter run -t lib/main_dev.dart`.
- [ ] Confirm `GET https://freedium-mirror.cfd/` is reachable from the device.
- [ ] Test share-in from a browser/WhatsApp to fread.
- [ ] Test airplane mode: feed cache, favorites, and offline copies still open.

---

## 10. Known Environment Constraints

| Constraint | Impact | Notes |
| :--- | :--- | :--- |
| Third-party mirror | Can change/die | Fallback + offline |
| iOS App Group signing | Device/IPA builds require Apple Developer Team provisioning | Both `Runner` (`id.fread.app`) and `ShareExtension` (`id.fread.app.ShareExtension`) must share the same `DEVELOPMENT_TEAM` and App Group `group.id.fread.app` |
| Web build unsupported | `dart:io` | Mobile only |
| No backend (all scraping in-app) | No sync; parsing/CPU cost is on the device | `ApiClient` + parsers ship in the app; heavy work runs in isolates |
| Large sitemap corpus | Data usage | Date window + cache + limit |
| Limited HTML renderer | Exotic tags may not render | WebView fallback |