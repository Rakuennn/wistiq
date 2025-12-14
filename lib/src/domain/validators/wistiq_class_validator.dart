import 'package:wistiq_project/src/core/errors/domain/domain_error.dart';
import 'package:wistiq_project/src/core/errors/result.dart';

class WistiqClassValidator {
  WistiqClassValidator._();

  static const int maxNameLength = 100;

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
