import 'package:wistiq_project/core/errors/domain_error.dart';
import 'package:wistiq_project/core/utils/result.dart';

/// Validator for wistiq class-related operations
class WistiqClassValidator {
  WistiqClassValidator._();

  /// Maximum length for class name
  static const int maxNameLength = 100;

  /// Validates a wistiq class name
  static Result<String, ValidationError> validateClassName(String name) {
    final trimmedName = name.trim();

    if (trimmedName.isEmpty) {
      return Result.failure(ValidationError.single('className', 'Class name cannot be empty'));
    }

    if (trimmedName.length > maxNameLength) {
      return Result.failure(
        ValidationError.single('className', 'Class name cannot exceed $maxNameLength characters'),
      );
    }

    return Result.success(trimmedName);
  }
}
