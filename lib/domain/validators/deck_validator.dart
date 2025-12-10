import 'package:wistiq_project/core/errors/domain_error.dart';
import 'package:wistiq_project/core/utils/result.dart';

/// Validator for deck-related operations
class DeckValidator {
  DeckValidator._();

  /// Minimum length for deck name
  static const int minNameLength = 1;

  /// Maximum length for deck name
  static const int maxNameLength = 100;

  /// Validates a deck name
  /// Returns a [Result] with the trimmed name on success, or [ValidationError] on failure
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

  /// Validates deck creation parameters
  static Result<({String deckName, int ownerId}), ValidationError> validateCreateDeck({
    required String deckName,
    required int ownerId,
  }) {
    final nameResult = validateDeckName(deckName);

    if (nameResult.isFailure) {
      return Result.failure(nameResult.errorOrNull!);
    }

    if (ownerId <= 0) {
      return Result.failure(ValidationError.single('ownerId', 'Owner ID must be positive'));
    }

    return Result.success((deckName: nameResult.valueOrNull!, ownerId: ownerId));
  }
}
