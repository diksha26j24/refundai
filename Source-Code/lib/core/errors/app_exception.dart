/// Base exception class for expected application-level errors.
class AppException implements Exception {
  const AppException(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() => message;
}

/// Raised when local offline storage cannot be read or written.
class StorageException extends AppException {
  const StorageException(super.message, {super.cause});
}

/// Raised when navigating to an unknown route or missing required arguments.
class RouteNotFoundException extends AppException {
  const RouteNotFoundException(super.message, {super.cause});
}
