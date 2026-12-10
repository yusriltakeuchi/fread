import 'package:fread/config/app_config.dart';
import 'package:logger/logger.dart';

abstract final class AppLog {
  static final Logger _logger = Logger(
    filter: ProductionFilter(),
    printer: PrettyPrinter(
      methodCount: 0,
      errorMethodCount: 4,
      lineLength: 90,
      colors: false,
      printEmojis: false,
      dateTimeFormat: DateTimeFormat.none,
    ),
    level: EnvConfig.verboseLogs ? Level.debug : Level.warning,
  );

  static void d(String message, [Object? error, StackTrace? stack]) =>
      _logger.d(message, error: error, stackTrace: stack);

  static void i(String message, [Object? error, StackTrace? stack]) =>
      _logger.i(message, error: error, stackTrace: stack);

  static void w(String message, [Object? error, StackTrace? stack]) =>
      _logger.w(message, error: error, stackTrace: stack);

  static void e(String message, [Object? error, StackTrace? stack]) =>
      _logger.e(message, error: error, stackTrace: stack);
}
