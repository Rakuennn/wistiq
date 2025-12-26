library;

sealed class Result<T, E> {
  const Result();

  const factory Result.ok(T value) = Ok<T, E>;
  const factory Result.err(E error) = Err<T, E>;

  R when<R>({
    required R Function(T value) ok,
    required R Function(E error) err,
  });

  bool get isOk => this is Ok<T, E>;
  bool get isErr => this is Err<T, E>;
}

final class Ok<T, E> extends Result<T, E> {
  final T value;

  const Ok(this.value);

  @override
  R when<R>({
    required R Function(T value) ok,
    required R Function(E error) err,
  }) => ok(value);
}

final class Err<T, E> extends Result<T, E> {
  final E error;

  const Err(this.error);

  @override
  R when<R>({
    required R Function(T value) ok,
    required R Function(E error) err,
  }) => err(error);
}
