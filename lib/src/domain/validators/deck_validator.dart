import 'package:wistiq_project/src/core/errors/domain/domain_error.dart';
import 'package:wistiq_project/src/core/errors/result.dart';

class DeckValidator {
  DeckValidator._();

  static const int minNameLength = 1;
  static const int maxNameLength = 100;

  static Result<String, ValidationError> validateDeckName(String name) {
    final trimmedName = name.trim();

    if (trimmedName.isEmpty) {
      return Result.failure(ValidationError.single('deckName', 'Deck name cannot be empty'));
    }

    if (trimmedName.length > maxNameLength) {
      return Result.failure(
        ValidationError.single('deckName', 'Deck name cannot exceed $maxNameLength characters'),
      );
    }

    return Result.success(trimmedName);
  }

  static Result<({String deckName, int ownerId}), ValidationError> validateCreateDeck({
    required String deckName,
    required int ownerId,
  }) {
    final nameResult = validateDeckName(deckName);

    if (nameResult.isFailure) {
      return Result.failure(nameResult.errorOrNull!);
    }

    if (ownerId < 0) {
      return Result.failure(ValidationError.single('ownerId', 'Owner ID must be positive'));
    }

    return Result.success((deckName: nameResult.valueOrNull!, ownerId: ownerId));
  }
}
