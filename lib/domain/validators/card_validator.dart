import 'package:wistiq_project/core/errors/domain_error.dart';
import 'package:wistiq_project/core/utils/result.dart';

/// Validator for card-related operations
class CardValidator {
  CardValidator._();

  /// Maximum length for card content
  static const int maxContentLength = 500;

  /// Validates card front content
  static Result<String, ValidationError> validateFront(String front) {
    final trimmedFront = front.trim();

    if (trimmedFront.isEmpty) {
      return Result.failure(ValidationError.single('front', 'Front side cannot be empty'));
    }

    if (trimmedFront.length > maxContentLength) {
      return Result.failure(
        ValidationError.single('front', 'Front side cannot exceed $maxContentLength characters'),
      );
    }

    return Result.success(trimmedFront);
  }

  /// Validates card back content
  static Result<String, ValidationError> validateBack(String back) {
    final trimmedBack = back.trim();

    if (trimmedBack.isEmpty) {
      return Result.failure(ValidationError.single('back', 'Back side cannot be empty'));
    }

    if (trimmedBack.length > maxContentLength) {
      return Result.failure(
        ValidationError.single('back', 'Back side cannot exceed $maxContentLength characters'),
      );
    }

    return Result.success(trimmedBack);
  }

  /// Validates card creation parameters
  static Result<({String front, String back, String hint}), ValidationError> validateCreateCard({
    required String front,
    required String back,
    String hint = '',
  }) {
    final Map<String, List<String>> errors = {};

    final frontResult = validateFront(front);
    if (frontResult.isFailure) {
      errors['front'] = frontResult.errorOrNull!.fieldErrors['front'] ?? [];
    }

    final backResult = validateBack(back);
    if (backResult.isFailure) {
      errors['back'] = backResult.errorOrNull!.fieldErrors['back'] ?? [];
    }

    if (errors.isNotEmpty) {
      return Result.failure(ValidationError(fieldErrors: errors));
    }

    return Result.success((
      front: frontResult.valueOrNull!,
      back: backResult.valueOrNull!,
      hint: hint.trim(),
    ));
  }
}
