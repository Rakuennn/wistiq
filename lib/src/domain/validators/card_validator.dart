import 'package:wistiq_project/resources/constants/app_constants.dart';
import 'package:wistiq_project/src/core/errors/error_codes.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';

class CardValidator {
  CardValidator._();

  static const int maxContentLength = AppConstants.cardBackMaxLength;

  static void validateFront(String front) {
    final String trimmedFront = front.trim();

    if (trimmedFront.isEmpty) {
      throw ValidationFailure(ErrorCode.cardFrontEmpty);
    }

    if (trimmedFront.length > maxContentLength) {
      throw ValidationFailure(
        ErrorCode.cardFrontTooLong,
        devInfo: 'max: $maxContentLength, actual: ${trimmedFront.length}',
      );
    }
  }

  static void validateBack(String back) {
    final trimmedBack = back.trim();

    if (trimmedBack.isEmpty) {
      throw ValidationFailure(ErrorCode.cardBackEmpty);
    }

    if (trimmedBack.length > maxContentLength) {
      throw ValidationFailure(
        ErrorCode.cardBackTooLong,
        devInfo: 'max: $maxContentLength, actual: ${trimmedBack.length}',
      );
    }
  }
}
