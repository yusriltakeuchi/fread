/// Build flavor for fread entrypoints (`main_dev.dart`, `main_staging.dart`,
/// `main_prod.dart`).
enum Flavor { dev, staging, prod }

/// Compile-time environment configuration. Override any value with
/// `--dart-define=KEY=VALUE`.
abstract final class EnvConfig {
  static Flavor currentFlavor = Flavor.dev;

  static const String appEnv = String.fromEnvironment(
    'APP_ENV',
    defaultValue: 'dev',
  );

  static const String mirrorBaseUrl = String.fromEnvironment(
    'MIRROR_BASE_URL',
    defaultValue: 'https://freedium-mirror.cfd',
  );

  static const String mirrorBase = mirrorBaseUrl;

  static const int connectTimeoutMs = int.fromEnvironment(
    'CONNECT_TIMEOUT_MS',
    defaultValue: 10000,
  );

  static const int receiveTimeoutMs = int.fromEnvironment(
    'RECEIVE_TIMEOUT_MS',
    defaultValue: 30000,
  );

  static const int corpusTimeoutMs = int.fromEnvironment(
    'CORPUS_TIMEOUT_MS',
    defaultValue: 60000,
  );

  static const int cacheBudgetMb = int.fromEnvironment(
    'CACHE_BUDGET_MB',
    defaultValue: 250,
  );

  static const bool enableCorpus = bool.fromEnvironment(
    'ENABLE_CORPUS',
    defaultValue: true,
  );

  static const bool enableWebFallback = bool.fromEnvironment(
    'ENABLE_WEB_FALLBACK',
    defaultValue: true,
  );

  static const bool verboseLogs = bool.fromEnvironment(
    'VERBOSE_LOGS',
    defaultValue: false,
  );

  static const String version = String.fromEnvironment(
    'APP_VERSION',
    defaultValue: '1.0.0',
  );

  static bool get isProd => currentFlavor == Flavor.prod || appEnv == 'prod';
}
