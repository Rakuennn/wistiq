import 'package:wistiq_project/resources/constants/app_constants.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';

class CardValidator {
  CardValidator._();

  static const int maxContentLength = AppConstants.cardBackMaxLength;

  static void validateFront(String front) {
    final String trimmedFront = front.trim();

    if (trimmedFront.isEmpty) {
      throw ValidationFailure('Front side cannot be empty');
    }

    if (trimmedFront.length > maxContentLength) {
      throw ValidationFailure('Front side cannot exceed $maxContentLength characters');
    }
  }

  static void validateBack(String back) {
    final trimmedBack = back.trim();

    if (trimmedBack.isEmpty) {
      throw ValidationFailure('Back side cannot be empty');
    }

    if (trimmedBack.length > maxContentLength) {
      throw ValidationFailure('Back side cannot exceed $maxContentLength characters');
    }

  }
}
