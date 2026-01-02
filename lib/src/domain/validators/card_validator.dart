import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';

class CardValidator {
  CardValidator._();

  static const int maxContentLength = 500;

  static Result<String, Failure> validateFront(String front) {
    final trimmedFront = front.trim();

    if (trimmedFront.isEmpty) {
      return Result.failure(ValidationFailure('Front side cannot be empty'));
    }

    if (trimmedFront.length > maxContentLength) {
      return Result.failure(
        ValidationFailure('Front side cannot exceed $maxContentLength characters'),
      );
    }

    return Result.success(trimmedFront);
  }

  static Result<String, Failure> validateBack(String back) {
    final trimmedBack = back.trim();

    if (trimmedBack.isEmpty) {
      return Result.failure(ValidationFailure('Back side cannot be empty'));
    }

    if (trimmedBack.length > maxContentLength) {
      return Result.failure(
        ValidationFailure('Back side cannot exceed $maxContentLength characters'),
      );
    }

    return Result.success(trimmedBack);
  }

  static Result<void, Failure> validateCreateCard({
    required String front,
    required String back,
    String hint = '',
  }) {
    validateFront(front);
    validateBack(back);
    return Result.success(null);
  }
}
