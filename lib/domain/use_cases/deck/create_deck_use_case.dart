import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/enum/visibility_level.dart';
import 'package:wistiq_project/core/logging/app_logger.dart';
import 'package:wistiq_project/core/utils/result.dart';
import 'package:wistiq_project/domain/entities/deck_entity.dart';
import 'package:wistiq_project/core/errors/domain_error.dart';
import 'package:wistiq_project/data/repositories/deck/deck_repository.dart';
import 'package:wistiq_project/domain/validators/deck_validator.dart';
import 'package:wistiq_project/data/repositories/deck/deck_repository_hive.dart';

/// Use case for creating a new deck
class CreateDeckUseCase {
  final IDeckRepository _deckRepository;

  CreateDeckUseCase(this._deckRepository);

  /// Creates a new deck with the given name and owner
  ///
  /// Returns [Result.success] with the new deck ID on success,
  /// or [Result.failure] with appropriate error on failure.
  Future<Result<int, DomainError>> execute({required String deckName, required int ownerId}) async {
    AppLogger.useCase('CreateDeckUseCase', params: {'deckName': deckName, 'ownerId': ownerId});

    // Validate input
    final validationResult = DeckValidator.validateCreateDeck(deckName: deckName, ownerId: ownerId);

    if (validationResult.isFailure) {
      return Result.failure(validationResult.errorOrNull!);
    }

    final validated = validationResult.valueOrNull!;

    try {
      final newDeck = DeckEntity(
        id: -1,
        ownerId: validated.ownerId,
        deckName: validated.deckName,
        deckCards: [],
        tags: [],
        visibilityLevel: VisibilityLevel.PRIVATE,
      );

      final deckId = await _deckRepository.createDeck(newDeck);

      AppLogger.info('Deck created successfully', tag: 'CreateDeckUseCase');
      return Result.success(deckId);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to create deck',
        tag: 'CreateDeckUseCase',
        error: e,
        stackTrace: stackTrace,
      );
      return Result.failure(UnexpectedError(message: 'Failed to create deck', originalError: e));
    }
  }
}

/// Provider for CreateDeckUseCase
final createDeckUseCaseProvider = Provider<CreateDeckUseCase>((ref) {
  return CreateDeckUseCase(ref.read(deckRepositoryProvider));
});
