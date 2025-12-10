/// Domain errors for the application
///
/// These errors represent business logic failures that can occur
/// in the domain layer. They are typed and provide meaningful context.
library;

/// Base class for all domain errors
sealed class DomainError {
  final String message;
  final String? code;

  const DomainError(this.message, {this.code});

  @override
  String toString() => 'DomainError($code): $message';
}

/// Resource was not found
final class NotFoundError extends DomainError {
  final String resource;
  final dynamic id;

  const NotFoundError({required this.resource, this.id, String? message})
    : super(message ?? '$resource not found${id != null ? ' (id: $id)' : ''}', code: 'NOT_FOUND');

  @override
  String toString() => 'NotFoundError: $resource${id != null ? ' (id: $id)' : ''}';
}

/// Validation failed
final class ValidationError extends DomainError {
  final Map<String, List<String>> fieldErrors;

  const ValidationError({required this.fieldErrors, String? message})
    : super(message ?? 'Validation failed', code: 'VALIDATION_ERROR');

  /// Creates a validation error with a single field error
  factory ValidationError.single(String field, String error) {
    return ValidationError(
      fieldErrors: {
        field: [error],
      },
    );
  }

  /// Creates a validation error with multiple field errors
  factory ValidationError.multiple(Map<String, String> errors) {
    return ValidationError(fieldErrors: errors.map((key, value) => MapEntry(key, [value])));
  }

  /// Returns all error messages as a flat list
  List<String> get allErrors => fieldErrors.values.expand((e) => e).toList();

  /// Returns the first error message for a specific field
  String? errorFor(String field) => fieldErrors[field]?.firstOrNull;

  @override
  String toString() => 'ValidationError: $fieldErrors';
}

/// Storage/Database operation failed
final class StorageError extends DomainError {
  final dynamic originalError;

  const StorageError({required String message, this.originalError})
    : super(message, code: 'STORAGE_ERROR');

  @override
  String toString() => 'StorageError: $message';
}

/// Network operation failed
final class NetworkError extends DomainError {
  final int? statusCode;
  final dynamic originalError;

  const NetworkError({required String message, this.statusCode, this.originalError})
    : super(message, code: 'NETWORK_ERROR');

  @override
  String toString() =>
      'NetworkError: $message${statusCode != null ? ' (status: $statusCode)' : ''}';
}

/// Unauthorized access
final class UnauthorizedError extends DomainError {
  const UnauthorizedError({String? message})
    : super(message ?? 'Unauthorized access', code: 'UNAUTHORIZED');
}

/// Forbidden access
final class ForbiddenError extends DomainError {
  const ForbiddenError({String? message}) : super(message ?? 'Access forbidden', code: 'FORBIDDEN');
}

/// Conflict error (e.g., duplicate entry)
final class ConflictError extends DomainError {
  final String resource;

  const ConflictError({required this.resource, String? message})
    : super(message ?? '$resource already exists', code: 'CONFLICT');

  @override
  String toString() => 'ConflictError: $resource already exists';
}

/// Unexpected error
final class UnexpectedError extends DomainError {
  final dynamic originalError;
  final StackTrace? stackTrace;

  const UnexpectedError({String? message, this.originalError, this.stackTrace})
    : super(message ?? 'An unexpected error occurred', code: 'UNEXPECTED');

  @override
  String toString() => 'UnexpectedError: $message';
}

/// Extension to convert exceptions to domain errors
extension ExceptionToDomainError on Exception {
  DomainError toDomainError() {
    return UnexpectedError(message: toString(), originalError: this);
  }
}
