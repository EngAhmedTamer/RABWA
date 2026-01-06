import 'exceptions.dart';
import 'failures.dart';

/// Error handler to convert exceptions to failures
class ErrorHandler {
  static Failure handleError(dynamic error) {
    if (error is AppException) {
      return _mapExceptionToFailure(error);
    }
    return ServerFailure(error.toString());
  }

  static Failure _mapExceptionToFailure(AppException exception) {
    if (exception is ServerException) {
      return ServerFailure(exception.message);
    } else if (exception is CacheException) {
      return CacheFailure(exception.message);
    } else if (exception is NetworkException) {
      return NetworkFailure(exception.message);
    } else if (exception is ValidationException) {
      return ValidationFailure(exception.message);
    } else if (exception is AuthException) {
      return AuthFailure(exception.message);
    } else if (exception is DatabaseException) {
      return DatabaseFailure(exception.message);
    } else if (exception is NotFoundException) {
      return NotFoundFailure(exception.message);
    }
    return ServerFailure(exception.message);
  }
}

