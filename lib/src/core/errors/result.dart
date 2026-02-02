library;

import 'package:wistiq_project/src/core/errors/failure.dart';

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

extension ResultExtension<T> on Result<T, Failure> {
  Result<T, Failure> onSuccess(void Function(T) action) {
    if (this is Ok<T, Failure>) action((this as Ok<T, Failure>).value);
    return this;
  }

  Result<T, Failure> onFailure(void Function(Failure) action) {
    if (this is Err<T, Failure>) action((this as Err<T, Failure>).error);
    return this;
  }
}