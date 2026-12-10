import 'package:dio/dio.dart';
import 'package:fread/core/networks/exceptions.dart';
import 'package:fread/core/parsing/devalue_parser.dart';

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
    this._displayMessage,
    this.requestId,
    this.statusCode,
  });

  final ErrorCode code;

  /// Technical message for logs.
  final String message;

  final String? _displayMessage;

  final String? requestId;
  final int? statusCode;

  String get displayMessage => _displayMessage ?? message;

  bool get isRetryable =>
      code == ErrorCode.networkError ||
      code == ErrorCode.networkTimeout ||
      code == ErrorCode.mirrorUnavailable;

  @override
  String toString() => 'Failure(${code.name}, $message)';
}

abstract final class ErrorHandler {
  static Failure fromException(Object error, {String? operation}) {
    if (error is Failure) return error;

    if (error is RateLimitException) {
      return Failure(
        code: ErrorCode.rateLimited,
        message: error.message,
        displayMessage: 'The mirror is limiting requests.',
      );
    }
    if (error is AccessDeniedException) {
      return Failure(
        code: ErrorCode.mirrorUnavailable,
        message: error.message,
        displayMessage: 'The mirror rejected the request.',
        statusCode: error.status,
      );
    }
    if (error is MirrorUnavailableException) {
      return Failure(
        code: ErrorCode.mirrorUnavailable,
        message: error.message,
        displayMessage: 'The mirror is having problems.',
        statusCode: error.status,
      );
    }
    if (error is ArticleNotFoundException) {
      return Failure(
        code: ErrorCode.articleNotFound,
        message: error.message,
        displayMessage: 'Article not found on this mirror.',
        statusCode: error.status,
      );
    }
    if (error is ParseException || error is DevalueException) {
      return Failure(
        code: ErrorCode.parseFailed,
        message: error.toString(),
        displayMessage: 'The page could not be read.',
      );
    }
    if (error is InvalidTargetException) {
      return Failure(
        code: ErrorCode.invalidUrl,
        message: error.message,
        displayMessage: error.message,
      );
    }
    if (error is OfflineMissingException) {
      return Failure(
        code: ErrorCode.offlineMissing,
        message: error.message,
        displayMessage: 'Offline copy not found.',
      );
    }
    if (error is StorageException) {
      return Failure(
        code: ErrorCode.storageFull,
        message: error.message,
        displayMessage: 'Storage is full.',
      );
    }
    if (error is CancelledException) {
      return Failure(
        code: ErrorCode.cancelled,
        message: error.message,
        displayMessage: 'Cancelled',
      );
    }
    if (error is DioException) return fromDio(error, operation: operation);

    return Failure(
      code: ErrorCode.unknown,
      message: error.toString(),
      displayMessage: 'Something went wrong.',
    );
  }

  static Failure fromDio(DioException error, {String? operation}) {
    final status = error.response?.statusCode;
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return Failure(
          code: ErrorCode.networkTimeout,
          message: 'Timeout${operation == null ? '' : ' while $operation'}',
          displayMessage: 'The connection took too long. Try again.',
          statusCode: status,
        );
      case DioExceptionType.connectionError:
        return Failure(
          code: ErrorCode.networkError,
          message:
              'Connection failed${operation == null ? '' : ' while $operation'}',
          displayMessage: 'Cannot reach the mirror.',
          statusCode: status,
        );
      case DioExceptionType.cancel:
        return const Failure(
          code: ErrorCode.cancelled,
          message: 'Cancelled',
          displayMessage: 'Cancelled',
        );
      case DioExceptionType.badResponse:
        if (status == 429) {
          return const Failure(
            code: ErrorCode.rateLimited,
            message: 'HTTP 429',
            displayMessage: 'The mirror is limiting requests.',
            statusCode: 429,
          );
        }
        if (status == 404) {
          return const Failure(
            code: ErrorCode.articleNotFound,
            message: 'HTTP 404',
            displayMessage: 'Article not found on this mirror.',
            statusCode: 404,
          );
        }
        if (status == 401 || status == 403) {
          return Failure(
            code: ErrorCode.mirrorUnavailable,
            message: 'HTTP $status',
            displayMessage: 'The mirror rejected the request.',
            statusCode: status,
          );
        }
        if (status != null && status >= 500) {
          return Failure(
            code: ErrorCode.mirrorUnavailable,
            message: 'HTTP $status',
            displayMessage: 'The mirror is having problems.',
            statusCode: status,
          );
        }
        return Failure(
          code: ErrorCode.networkError,
          message: 'HTTP ${status ?? '?'}',
          displayMessage: 'The request failed.',
          statusCode: status,
        );
      case DioExceptionType.badCertificate:
      case DioExceptionType.transformTimeout:
      case DioExceptionType.unknown:
        return Failure(
          code: ErrorCode.networkError,
          message: error.message ?? error.toString(),
          displayMessage: 'Cannot reach the mirror.',
        );
    }
  }
}
