import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/core/models/enum/visibility_level.dart';
import 'package:wistiq_project/src/domain/entities/deck_entity.dart';
import 'package:wistiq_project/src/data/repositories/deck/deck_repository.dart';
import 'package:wistiq_project/src/domain/validators/deck_validator.dart';
import 'package:wistiq_project/src/data/repositories/deck/deck_repository_hive.dart';

class CreateDeckUseCase with FailureHandler {
  final DeckRepository _deckRepository;

  CreateDeckUseCase(this._deckRepository);

  Future<Result<int, Failure>> call({required String deckName, required int ownerId}) async {
    return safeExecute(() async {
      (DeckValidator.validateCreateDeck(deckName: deckName, ownerId: ownerId)).getOrThrow;

      final newDeck = DeckEntity(
        id: -1,
        ownerId: ownerId,
        deckName: deckName,
        deckCards: [],
        tags: [],
        visibilityLevel: VisibilityLevel.PRIVATE,
      );

      final deckId = (await _deckRepository.createDeck(newDeck)).getOrThrow;
      return deckId;
    });
  }
}

final createDeckUseCaseProvider = Provider<CreateDeckUseCase>((ref) {
  return CreateDeckUseCase(ref.read(deckRepositoryProvider));
});
