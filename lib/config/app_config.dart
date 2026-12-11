import 'package:fread/config/env_config.dart';

export 'env_config.dart';

/// Compile-time and runtime constants shared by the whole app.
abstract final class AppConfig {
  static const String appName = 'fread';
  static const String version = EnvConfig.version;
  static const String buildNumber = String.fromEnvironment(
    'APP_BUILD',
    defaultValue: '1',
  );
  static const String packageName = 'id.fread.app';

  /// Public project, author, and support destinations used by the About screen.
  static const String authorHandle = '@yusriltakeuchi';
  static const String authorUrl = 'https://github.com/yusriltakeuchi';
  static const String repositoryUrl = 'https://github.com/yusriltakeuchi/fread';
  static const String repositoryDisplay = 'github.com/yusriltakeuchi/fread';
  static const String supportEmail = 'hello@fread.id';
  static const String websiteUrl = 'https://fread.id';

  /// Minimum time the splash screen stays visible, to avoid a flash.
  static const Duration splashMinimum = Duration(milliseconds: 350);

  /// Debounce used when the reader saves progress.
  static const Duration progressSaveDebounce = Duration(seconds: 2);

  /// Debounce for quick search typing.
  static const Duration searchDebounce = Duration(milliseconds: 250);

  /// Minimum interval between progress UI emissions (10 Hz).
  static const Duration progressEmitInterval = Duration(milliseconds: 100);

  /// Rate-limit (HTTP 429) retry lockout duration.
  static const Duration rateLimitCooldown = Duration(seconds: 15);

  static const double readerMaxWidth = 640;
  static const double readerHorizontalPadding = 22;
}
