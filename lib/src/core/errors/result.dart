/// Result Pattern for handling success/failure outcomes
///
/// Usage:
/// ```dart
/// Future<Result<User, DomainError>> fetchUser(int id) async {
///   try {
///     final user = await repository.fetchUser(id);
///     return Result.success(user);
///   } catch (e) {
///     return Result.failure(DomainError.unexpected(e.toString()));
///   }
/// }
///
/// Handling the result
/// result.when(
///   success: (user) => print(user.name),
///   failure: (error) => print(error.message),
/// );
/// ```
library;

sealed class Result<T, E> {
  const Result();

  /// Creates a success result with the given value
  const factory Result.success(T value) = Success<T, E>;

  /// Creates a failure result with the given error
  const factory Result.failure(E error) = Failure<T, E>;

  /// Pattern matching on the result
  R when<R>({required R Function(T value) success, required R Function(E error) failure});

  /// Returns true if the result is a success
  bool get isSuccess;

  /// Returns true if the result is a failure
  bool get isFailure;

  /// Returns the value if success, otherwise null
  T? get valueOrNull;

  /// Returns the error if failure, otherwise null
  E? get errorOrNull;

  /// Maps the success value to a new type
  Result<R, E> map<R>(R Function(T value) transform);

  /// Flat maps the success value to a new Result
  Result<R, E> flatMap<R>(Result<R, E> Function(T value) transform);

  /// Returns the value or a default computed from the error
  T getOrElse(T Function(E error) onError);

  /// Returns the value or throws an exception
  T getOrThrow();
}

/// Represents a successful result
final class Success<T, E> extends Result<T, E> {
  final T value;

  const Success(this.value);

  @override
  R when<R>({required R Function(T value) success, required R Function(E error) failure}) =>
      success(value);

  @override
  bool get isSuccess => true;

  @override
  bool get isFailure => false;

  @override
  T? get valueOrNull => value;

  @override
  E? get errorOrNull => null;

  @override
  Result<R, E> map<R>(R Function(T value) transform) => Result.success(transform(value));

  @override
  Result<R, E> flatMap<R>(Result<R, E> Function(T value) transform) => transform(value);

  @override
  T getOrElse(T Function(E error) onError) => value;

  @override
  T getOrThrow() => value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Success<T, E> && value == other.value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => 'Success($value)';
}

/// Represents a failed result
final class Failure<T, E> extends Result<T, E> {
  final E error;

  const Failure(this.error);

  @override
  R when<R>({required R Function(T value) success, required R Function(E error) failure}) =>
      failure(error);

  @override
  bool get isSuccess => false;

  @override
  bool get isFailure => true;

  @override
  T? get valueOrNull => null;

  @override
  E? get errorOrNull => error;

  @override
  Result<R, E> map<R>(R Function(T value) transform) => Result.failure(error);

  @override
  Result<R, E> flatMap<R>(Result<R, E> Function(T value) transform) => Result.failure(error);

  @override
  T getOrElse(T Function(E error) onError) => onError(error);

  @override
  T getOrThrow() => throw error as Object;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Failure<T, E> && error == other.error;

  @override
  int get hashCode => error.hashCode;

  @override
  String toString() => 'Failure($error)';
}

/// Extension methods for Result
extension ResultExtensions<T, E> on Result<T, E> {
  /// Converts a Result to a Future
  Future<T> toFuture() async {
    return when(success: (value) => value, failure: (error) => throw error as Object);
  }
}

// Extension methods for Future<Result>
extension FutureResultExtensions<T, E> on Future<Result<T, E>> {
  // Maps the success value of a Future<Result>
  Future<Result<R, E>> mapAsync<R>(R Function(T value) transform) async {
    final result = await this;
    return result.map(transform);
  }

  // Flat maps the success value of a Future<Result>
  Future<Result<R, E>> flatMapAsync<R>(Future<Result<R, E>> Function(T value) transform) async {
    final result = await this;
    return result.when(
      success: (value) => transform(value),
      failure: (error) => Future.value(Result.failure(error)),
    );
  }
}

/// Extension for mapping error types across layers
extension ResultErrorMapping<T, E> on Result<T, E> {
  /// Maps the error type to a new error type
  /// Useful for converting errors between layers (e.g., RepositoryError → DomainError)
  Result<T, E2> mapError<E2>(E2 Function(E e) convert) {
    return when(success: (v) => Result.success(v), failure: (e) => Result.failure(convert(e)));
  }
}

/// Extension for mapping error types on Future<Result>
extension FutureResultErrorMapping<T, E> on Future<Result<T, E>> {
  /// Maps the error type asynchronously
  Future<Result<T, E2>> mapErrorAsync<E2>(E2 Function(E e) convert) async {
    final result = await this;
    return result.mapError(convert);
  }
}
