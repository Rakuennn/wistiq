/// Repository layer errors
///
/// These errors represent data access failures that occur in the repository layer.
/// They wrap low-level exceptions (network, database, cache) and provide context.
library;

import 'package:wistiq_project/src/core/errors/repository/error_code/cache_error_code.dart';
import 'package:wistiq_project/src/core/errors/repository/error_code/local_db_error_code.dart';
import 'package:wistiq_project/src/core/errors/repository/error_code/network_error_code.dart';

/// Base class for all repository errors
sealed class RepositoryError {
  /// Human-readable error message
  String get message;

  /// Operation type that caused the error
  String get code;

  /// Stack trace where the error occurred
  StackTrace? get stackTrace;

  /// Original exception that caused this error
  dynamic get originalError;
}

/// Network-related errors (API calls, HTTP failures)
final class NetworkRepoError extends RepositoryError {
  final NetworkErrorCode errorCode;
  final String? customMessage;
  final int? httpStatusCode;

  @override
  String get message => customMessage ?? errorCode.description;

  @override
  String get code => errorCode.code;

  @override
  final StackTrace? stackTrace;

  @override
  final dynamic originalError;

  NetworkRepoError({
    required this.errorCode,
    this.customMessage,
    this.httpStatusCode,
    this.stackTrace,
    this.originalError,
  });

  @override
  String toString() {
    final status = httpStatusCode != null ? ' (HTTP $httpStatusCode)' : '';
    return '$runtimeType[$code]: $message$status';
  }
}

/// Database-related errors (Hive, SQLite, etc.)
final class DatabaseRepoError extends RepositoryError {
  final LocalDbErrorCode errorCode;
  final String? customMessage;

  @override
  String get message => customMessage ?? errorCode.description;

  @override
  String get code => errorCode.code;

  @override
  final StackTrace? stackTrace;

  @override
  final dynamic originalError;

  /// Name of the table/box that caused the error
  final String? tableName;

  DatabaseRepoError({
    required this.errorCode,
    this.customMessage,
    this.stackTrace,
    this.originalError,
    this.tableName,
  });

  @override
  String toString() {
    final table = tableName != null ? ', table: $tableName' : '';
    final cause = originalError != null ? ', cause: ${originalError.runtimeType}' : '';
    return '$runtimeType[$code]: $message$table$cause';
  }
}

/// Cache-related errors (SharedPreferences, in-memory cache)
final class CacheRepoError extends RepositoryError {
  final CacheErrorCode errorCode;
  final String? customMessage;

  @override
  String get message => customMessage ?? errorCode.description;

  @override
  String get code => errorCode.code;

  @override
  final StackTrace? stackTrace;

  @override
  final dynamic originalError;

  /// Cache key that caused the error
  final String? key;

  CacheRepoError({
    required this.errorCode,
    this.customMessage,
    this.stackTrace,
    this.originalError,
    this.key,
  });

  @override
  String toString() {
    final key = this.key != null ? ', key: ${this.key}' : '';
    final cause = originalError != null ? ', cause: ${originalError.runtimeType}' : '';
    return '$runtimeType[$code]: $message$key$cause';
  }
}

/// Unexpected/unknown repository errors
final class UnexpectedRepoError extends RepositoryError {
  @override
  final String message;

  @override
  String get code => 'REPO-UNEXPECTED';

  @override
  final StackTrace? stackTrace;

  @override
  final dynamic originalError;

  UnexpectedRepoError({required this.message, this.stackTrace, this.originalError});

  @override
  String toString() => '$runtimeType[$code]: $message';
}

/// Extension to convert exceptions to repository errors
extension ExceptionToRepositoryError on Exception {
  RepositoryError toRepositoryError({StackTrace? stackTrace}) {
    return UnexpectedRepoError(message: toString(), originalError: this, stackTrace: stackTrace);
  }
}
