library;

sealed class Result<T, E> {
  const Result();

  const factory Result.success(T value) = Ok<T, E>;
  const factory Result.failure(E error) = Err<T, E>;

  R when<R>({required R Function(T value) success, required R Function(E error) failure});

  bool get isSuccess => this is Ok<T, E>;
  bool get isFailure => this is Err<T, E>;

  T get getOrThrow;
}

final class Ok<T, E> extends Result<T, E> {
  final T value;

  const Ok(this.value);

  @override
  R when<R>({required R Function(T value) success, required R Function(E error) failure}) => success(value);

  @override
  T get getOrThrow => value;
}

final class Err<T, E> extends Result<T, E> {
  final E error;

  const Err(this.error);

  @override
  R when<R>({required R Function(T value) success, required R Function(E error) failure}) => failure(error);

  @override
  T get getOrThrow => throw error as Object;
}
