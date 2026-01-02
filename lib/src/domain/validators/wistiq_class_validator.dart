import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';

class WistiqClassValidator {
  WistiqClassValidator._();

  static const int maxNameLength = 100;

  static Result<void, Failure> validateClassName(String name) {
    final trimmedName = name.trim();

    if (trimmedName.isEmpty) {
      return Result.failure(ValidationFailure('Class name cannot be empty'));
    }

    if (trimmedName.length > maxNameLength) {
      return Result.failure(
        ValidationFailure('Class name cannot exceed $maxNameLength characters'),
      );
    }

    return Result.success(null);
  }
}
