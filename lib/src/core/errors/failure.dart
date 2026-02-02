import 'package:equatable/equatable.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:wistiq_project/src/core/errors/error_codes.dart';
import 'package:wistiq_project/src/core/errors/result.dart';

abstract class Failure extends Equatable {
  final String errorCode;
  final String? devInfo;

  const Failure(this.errorCode, {this.devInfo});

  @override
  List<Object?> get props => [errorCode, devInfo];

  @override
  String toString() => '$errorCode${devInfo != null ? ' | $devInfo' : ''}';
}

class DatabaseFailure extends Failure {
  const DatabaseFailure(super.errorCode, {super.devInfo});
}

class ValidationFailure extends Failure {
  const ValidationFailure(super.errorCode, {super.devInfo});
}

class NotFoundFailure extends Failure {
  const NotFoundFailure(super.errorCode, {super.devInfo});
}

class UnexpectedFailure extends Failure {
  const UnexpectedFailure(super.errorCode, {super.devInfo});
}

Future<Result<T, Failure>> repoSafeExecute<T>(Future<T> Function() action) async {
  try {
    final result = await action();
    return Result.success(result);
  } on HiveError catch (e) {
    return Result.failure(DatabaseFailure(ErrorCode.databaseError, devInfo: e.message));
  } on NotFoundFailure catch (e) {
    return Result.failure(e);
  } catch (e) {
    return Result.failure(UnexpectedFailure(ErrorCode.unexpected, devInfo: e.toString()));
  }
}

Future<Result<T, Failure>> usecaseSafeExecute<T>(Future<T> Function() action) async {
  try {
    final result = await action();
    return Result.success(result);
  } on ValidationFailure catch (e) {
    return Result.failure(e);
  } on NotFoundFailure catch (e) {
    return Result.failure(e);
  } catch (e) {
    return Result.failure(UnexpectedFailure(ErrorCode.unexpected, devInfo: e.toString()));
  }
}
