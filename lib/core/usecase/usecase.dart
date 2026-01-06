/// Base use case interface
/// T: Return type
/// P: Parameters
abstract class UseCase<T, P> {
  Future<T> call(P params);
}

/// Use case without parameters
abstract class UseCaseNoParams<T> {
  Future<T> call();
}

/// Use case with void return
abstract class UseCaseVoid<P> {
  Future<void> call(P params);
}

/// Use case void without parameters
abstract class UseCaseVoidNoParams {
  Future<void> call();
}

/// No parameters class
class NoParams {
  const NoParams();
}

