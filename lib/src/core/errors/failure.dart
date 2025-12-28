import 'package:equatable/equatable.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:wistiq_project/src/core/errors/result.dart';

abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [];
}

class DatabaseFailure extends Failure {
  const DatabaseFailure(super.message);
}

extension FutureResultExtension<T> on Future<T> {
  Future<Result<T, Failure>> toResult() async {
    try {
      final value = await this;
      return Result.ok(value);
    } on HiveError catch (e) {
      return Result.err(DatabaseFailure("Database error: ${e.message}"));
    } catch (e) {
      return Result.err(DatabaseFailure("Database error: ${e.toString()}"));
    }
  }
}

extension SyncResultExtension<T> on T {
  Result<T, Failure> toResult() {
    try {
      return Result.ok(this);
    } on HiveError catch (e) {
      return Result.err(DatabaseFailure("Database error: ${e.message}"));
    } catch (e) {
      return Result.err(DatabaseFailure("Database error: ${e.toString()}"));
    }
  }
}