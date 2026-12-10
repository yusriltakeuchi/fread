import 'package:fread/config/app_config.dart';
import 'package:fread/core/utils/hash_utils.dart';
import 'package:logger/logger.dart';

final RegExp _logUrlPattern = RegExp(r'https?://[^\s]+', caseSensitive: false);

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

  /// Redacts full article URLs so logs never leak reading history.
  static String redactUrl(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null || uri.host.isEmpty) return '<redacted-url>';
    final hash = HashUtils.sha1Text(url).substring(0, 8);
    return '${uri.scheme}://${uri.host}/<redacted:$hash>';
  }

  /// Replaces any embedded http(s) URLs in a log line with redacted forms.
  static String redact(String message) {
    if (!message.contains('http://') && !message.contains('https://')) {
      return message;
    }
    return message.replaceAllMapped(
      _logUrlPattern,
      (match) => redactUrl(match.group(0) ?? ''),
    );
  }

  static void d(String message, [Object? error, StackTrace? stack]) =>
      _logger.d(redact(message), error: error, stackTrace: stack);

  static void i(String message, [Object? error, StackTrace? stack]) =>
      _logger.i(redact(message), error: error, stackTrace: stack);

  static void w(String message, [Object? error, StackTrace? stack]) =>
      _logger.w(redact(message), error: error, stackTrace: stack);

  static void e(String message, [Object? error, StackTrace? stack]) =>
      _logger.e(redact(message), error: error, stackTrace: stack);
}
