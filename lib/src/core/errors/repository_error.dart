/// Repository layer errors
///
/// These errors represent data access failures that occur in the repository layer.
/// They wrap low-level exceptions (network, database, cache) and provide context.
library;

/// Base class for all repository errors
sealed class RepositoryError {
  /// Human-readable error message
  String get message;

  /// Stack trace where the error occurred
  StackTrace? get stackTrace;

  /// Original exception that caused this error
  dynamic get originalError;
}

/// Network-related errors (API calls, HTTP failures)
final class NetworkRepoError extends RepositoryError {
  @override
  final String message;

  @override
  final StackTrace? stackTrace;

  @override
  final dynamic originalError;

  /// HTTP status code if available
  final int? statusCode;

  NetworkRepoError({required this.message, this.stackTrace, this.originalError, this.statusCode});

  @override
  String toString() =>
      'NetworkRepoError: $message${statusCode != null ? ' (status: $statusCode)' : ''}';
}

/// Database-related errors (Hive, SQLite, etc.)
final class DatabaseRepoError extends RepositoryError {
  @override
  final String message;

  @override
  final StackTrace? stackTrace;

  @override
  final dynamic originalError;

  /// Name of the table/box that caused the error
  final String? tableName;

  DatabaseRepoError({required this.message, this.stackTrace, this.originalError, this.tableName});

  @override
  String toString() =>
      'DatabaseRepoError: $message${tableName != null ? ' (table: $tableName)' : ''}';
}

/// Cache-related errors (SharedPreferences, in-memory cache)
final class CacheRepoError extends RepositoryError {
  @override
  final String message;

  @override
  final StackTrace? stackTrace;

  @override
  final dynamic originalError;

  /// Cache key that caused the error
  final String? key;

  CacheRepoError({required this.message, this.stackTrace, this.originalError, this.key});

  @override
  String toString() => 'CacheRepoError: $message${key != null ? ' (key: $key)' : ''}';
}

/// Unexpected/unknown repository errors
final class UnexpectedRepoError extends RepositoryError {
  @override
  final String message;

  @override
  final StackTrace? stackTrace;

  @override
  final dynamic originalError;

  UnexpectedRepoError({required this.message, this.stackTrace, this.originalError});

  @override
  String toString() => 'UnexpectedRepoError: $message';
}

/// Extension to convert exceptions to repository errors
extension ExceptionToRepositoryError on Exception {
  RepositoryError toRepositoryError({StackTrace? stackTrace}) {
    return UnexpectedRepoError(message: toString(), originalError: this, stackTrace: stackTrace);
  }
}
