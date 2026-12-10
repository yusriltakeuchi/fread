/// Compile-time and runtime constants shared by the whole app.
abstract final class AppConfig {
  static const String appName = 'fread';
  static const String version = '1.0.0';
  static const String buildNumber = '1';
  static const String packageName = 'fread';

  /// Public project and support destinations used by the About screen.
  static const String repositoryUrl = 'https://github.com/birmehto/Freedium';
  static const String supportEmail = 'hello@fread.id';
  static const String websiteUrl = 'https://fread.id';

  /// Minimum time the splash screen stays visible, to avoid a flash.
  static const Duration splashMinimum = Duration(milliseconds: 350);

  /// Debounce used when the reader saves progress.
  static const Duration progressSaveDebounce = Duration(seconds: 2);

  /// Debounce for quick search typing.
  static const Duration searchDebounce = Duration(milliseconds: 250);

  static const double readerMaxWidth = 680;
  static const double readerHorizontalPadding = 20;
}

/// Values that change per build target. Override with `--dart-define`.
abstract final class EnvConfig {
  static const String flavor = String.fromEnvironment(
    'FLAVOR',
    defaultValue: 'dev',
  );

  static const String mirrorBase = String.fromEnvironment(
    'MIRROR_BASE_URL',
    defaultValue: 'https://freedium-mirror.cfd',
  );

  static const bool verboseLogs = bool.fromEnvironment(
    'VERBOSE_LOGS',
    defaultValue: true,
  );

  static bool get isProd => flavor == 'prod';
}
