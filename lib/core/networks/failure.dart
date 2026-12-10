/// Pure Dart error taxonomy shared across domain, infrastructure, and UI layers.
/// Must NOT import Flutter, Dio, or dart:io.
library;

enum ErrorCode {
  networkError,
  networkTimeout,
  rateLimited,
  mirrorUnavailable,
  articleNotFound,
  parseFailed,
  invalidUrl,
  offlineMissing,
  storageFull,
  cacheMiss,
  cancelled,
  shareUnsupported,
  unknown,
}

class Failure {
  const Failure({
    required this.code,
    required this.message,
    String? displayMessage,
    this.requestId,
    this.statusCode,
  }) : _localizedMessage = displayMessage;

  final ErrorCode code;

  /// Technical message for logs (never shown raw in UI).
  final String message;

  final String? _localizedMessage;
  final String? requestId;
  final int? statusCode;

  String get displayMessage => _localizedMessage ?? message;

  /// Access denied (401/403) is mapped to `mirrorUnavailable` for UX fallback,
  /// but must not be auto-retried on the same mirror.
  bool get isRetryable =>
      code == ErrorCode.networkError ||
      code == ErrorCode.networkTimeout ||
      (code == ErrorCode.mirrorUnavailable &&
          statusCode != 401 &&
          statusCode != 403);

  @override
  String toString() => 'Failure(${code.name}, $message)';
}
