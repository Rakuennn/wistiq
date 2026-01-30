import 'package:equatable/equatable.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:wistiq_project/src/core/errors/result.dart';

abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];

  @override
  String toString() => message;
}

class DatabaseFailure extends Failure {
  const DatabaseFailure(super.message);
}

class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure(super.message);
}

class UnexpectedFailure extends Failure {
  const UnexpectedFailure(super.message);
}

Future<Result<T, Failure>> repoSafeExecute<T>(Future<T> Function() action) async {
  try {
    final result = await action();
    return Result.success(result);
  } on HiveError catch (e) {
    return Result.failure(DatabaseFailure('Database error: ${e.message}'));
  } on NotFoundFailure catch (e) {
    return Result.failure(NotFoundFailure('Not found error: ${e.message}'));
  } catch (e) {
    return Result.failure(UnexpectedFailure('Unexpected error: ${e.toString()}'));
  }
}

Future<Result<T, Failure>> usecaseSafeExecute<T>(Future<T> Function() action) async {
  try {
    final result = await action();
    return Result.success(result);
  } on ValidationFailure catch (e) {
    return Result.failure(ValidationFailure('Validation error:${e.message}'));
  } on NotFoundFailure catch (e) {
    return Result.failure(NotFoundFailure('Not found error:${e.message}'));
  } catch (e) {
    return Result.failure(UnexpectedFailure('Unexpected error: ${e.toString()}'));
  }
}
