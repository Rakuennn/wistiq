import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/core/models/enum/visibility_level.dart';
import 'package:wistiq_project/src/domain/entities/deck_entity.dart';
import 'package:wistiq_project/src/core/errors/domain/domain_error.dart';
import 'package:wistiq_project/src/data/repositories/deck/deck_repository.dart';
import 'package:wistiq_project/src/domain/validators/deck_validator.dart';
import 'package:wistiq_project/src/data/repositories/deck/deck_repository_hive.dart';

class CreateDeckUseCase {
  final DeckRepository _deckRepository;

  CreateDeckUseCase(this._deckRepository);

  Future<Result<int, DomainError>> execute({required String deckName, required int ownerId}) async {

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

      return Result.success(deckId);
    } catch (e) {
      return Result.failure(UnexpectedError(message: 'Failed to create deck', originalError: e));
    }
  }
}

final createDeckUseCaseProvider = Provider<CreateDeckUseCase>((ref) {
  return CreateDeckUseCase(ref.read(deckRepositoryProvider));
});
