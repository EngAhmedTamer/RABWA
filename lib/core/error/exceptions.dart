/// Base exception class
abstract class AppException implements Exception {
  final String message;
  final String? code;

  const AppException(this.message, {this.code});

  @override
  String toString() => message;
}

/// Server exception
class ServerException extends AppException {
  const ServerException(super.message, {super.code});
}

/// Cache exception
class CacheException extends AppException {
  const CacheException(super.message, {super.code});
}

/// Network exception
class NetworkException extends AppException {
  const NetworkException(super.message, {super.code});
}

/// Validation exception
class ValidationException extends AppException {
  const ValidationException(super.message, {super.code});
}

/// Authentication exception
class AuthException extends AppException {
  const AuthException(super.message, {super.code});
}

/// Database exception
class DatabaseException extends AppException {
  const DatabaseException(super.message, {super.code});
}

/// Not found exception
class NotFoundException extends AppException {
  const NotFoundException(super.message, {super.code});
}

