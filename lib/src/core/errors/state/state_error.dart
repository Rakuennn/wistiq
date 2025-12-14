/// State layer errors (Presentation)
///
/// These errors represent failures in the state management layer.
/// They provide user-friendly messages and wrap domain errors for debugging.
library;

import 'package:wistiq_project/src/core/errors/domain/domain_error.dart';

/// Base class for all state/presentation layer errors
sealed class StateError {
  /// User-friendly error message for display in UI
  String get userMessage;

  /// The underlying domain error that caused this state error.
  /// Useful for debugging and logging.
  DomainError? get cause;
}

/// Error that occurs during data loading operations
final class LoadingStateError extends StateError {
  @override
  final String userMessage;

  @override
  final DomainError? cause;

  LoadingStateError(this.userMessage, {this.cause});

  @override
  String toString() => 'LoadingStateError: $userMessage';
}

/// Error that occurs during user actions (create, update, delete)
final class ActionStateError extends StateError {
  /// The action that failed (e.g., "สร้าง class", "ลบ deck")
  final String action;

  @override
  final DomainError? cause;

  ActionStateError(this.action, {this.cause});

  @override
  String get userMessage => 'ไม่สามารถ$actionได้';

  @override
  String toString() => 'ActionStateError: $userMessage';
}

/// Error that occurs during form validation in UI
final class ValidationStateError extends StateError {
  /// Field-specific error messages
  final Map<String, String> fieldErrors;

  @override
  final DomainError? cause;

  ValidationStateError({required this.fieldErrors, this.cause});

  @override
  String get userMessage => fieldErrors.values.firstOrNull ?? 'ข้อมูลไม่ถูกต้อง';

  /// Get error message for a specific field
  String? errorFor(String field) => fieldErrors[field];

  @override
  String toString() => 'ValidationStateError: $fieldErrors';
}

/// Unexpected error in state layer
final class UnexpectedStateError extends StateError {
  @override
  final String userMessage;

  @override
  final DomainError? cause;

  UnexpectedStateError({this.userMessage = 'เกิดข้อผิดพลาด กรุณาลองใหม่อีกครั้ง', this.cause});

  @override
  String toString() => 'UnexpectedStateError: $userMessage';
}

/// Extension for debugging error chains
extension StateErrorDebug on StateError {
  /// Returns a formatted string showing the full error chain across all layers
  String get debugChain {
    final buffer = StringBuffer()..writeln('🔴 StateError: $userMessage');

    if (cause != null) {
      buffer.writeln('  └─ 🟠 DomainError [${cause!.code}]: ${cause!.message}');
      if (cause!.cause != null) {
        buffer.writeln('      └─ 🟡 RepositoryError: ${cause!.cause!.message}');
      }
    }
    return buffer.toString();
  }

  /// Returns a simple error chain for logging
  String get errorChainLog {
    final parts = <String>[userMessage];
    if (cause != null) {
      parts.add(cause!.message);
      if (cause!.cause != null) {
        parts.add(cause!.cause!.message);
      }
    }
    return parts.join(' <- ');
  }
}

/// Extension to map DomainError to StateError easily
extension DomainErrorToStateError on DomainError {
  /// Convert to a loading error
  LoadingStateError toLoadingError(String userMessage) {
    return LoadingStateError(userMessage, cause: this);
  }

  /// Convert to an action error
  ActionStateError toActionError(String action) {
    return ActionStateError(action, cause: this);
  }

  /// Convert to unexpected error
  UnexpectedStateError toUnexpectedError({String? userMessage}) {
    return UnexpectedStateError(
      userMessage: userMessage ?? 'เกิดข้อผิดพลาด กรุณาลองใหม่อีกครั้ง',
      cause: this,
    );
  }
}
