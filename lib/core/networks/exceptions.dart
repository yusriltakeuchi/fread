/// Transport and parsing exceptions. They never cross the repository boundary;
/// [ErrorHandler] maps them to a [Failure].
sealed class AppException implements Exception {
  const AppException(this.message);
  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

class InvalidTargetException extends AppException {
  const InvalidTargetException(super.message);
}

class ParseException extends AppException {
  const ParseException(super.message);
}

class ArticleNotFoundException extends AppException {
  const ArticleNotFoundException(super.message, {this.status});
  final int? status;
}

class RateLimitException extends AppException {
  const RateLimitException(super.message);
}

class MirrorUnavailableException extends AppException {
  const MirrorUnavailableException(super.message, {this.status});
  final int? status;
}

class AccessDeniedException extends AppException {
  const AccessDeniedException(super.message, {this.status});
  final int? status;
}

class OfflineMissingException extends AppException {
  const OfflineMissingException(super.message);
}

class CancelledException extends AppException {
  const CancelledException([super.message = 'Cancelled']);
}

class StorageException extends AppException {
  const StorageException(super.message);
}
