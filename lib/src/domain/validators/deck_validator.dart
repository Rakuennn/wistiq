import 'package:wistiq_project/resources/constants/app_constants.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';

class DeckValidator {
  DeckValidator._();

  static const int maxNameLength = AppConstants.deckNameMaxLength;

  static Result<void, Failure> validateDeckName(String name) {
    final trimmedName = name.trim();

    if (trimmedName.isEmpty) {
      return Result.failure(ValidationFailure('Deck name cannot be empty'));
    }

    if (trimmedName.length > maxNameLength) {
      return Result.failure(ValidationFailure('Deck name cannot exceed $maxNameLength characters'));
    }

    return Result.success(null);
  }
}
