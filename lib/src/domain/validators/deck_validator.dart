import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';

class DeckValidator {
  DeckValidator._();

  static const int minNameLength = 1;
  static const int maxNameLength = 100;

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

  static Result<void, Failure> validateCreateDeck({
    required String deckName,
    required int ownerId,
  }) {
    validateDeckName(deckName);

    if (ownerId < 0) {
      return Result.failure(ValidationFailure('Owner ID must be positive'));
    }

    return Result.success(null);
  }
}
