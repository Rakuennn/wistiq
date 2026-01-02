import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/domain/entities/deck_entity.dart';
import 'package:wistiq_project/src/data/repositories/deck/deck_repository.dart';
import 'package:wistiq_project/src/data/repositories/deck/deck_repository_hive.dart';

class ManageDeckTagsUseCase with FailureHandler {
  final DeckRepository _deckRepository;

  ManageDeckTagsUseCase(this._deckRepository);

  Future<Result<DeckEntity, Failure>> addTag({required int deckId, required int tagId}) async {
    return safeExecute(() async {
      final deck = (await _deckRepository.fetchDeckById(deckId)).getOrThrow;

      if (deck.tags.contains(tagId)) {
        throw ValidationFailure('Tag already exists in deck');
      }

      final updatedDeck = deck.copyWith(tags: [...deck.tags, tagId]);
      (await _deckRepository.updateDeck(updatedDeck)).getOrThrow;

      return updatedDeck;
    });
  }

  Future<Result<DeckEntity, Failure>> removeTag({required int deckId, required int tagId}) async {
    return safeExecute(() async {
      final deck = (await _deckRepository.fetchDeckById(deckId)).getOrThrow;

      if (!deck.tags.contains(tagId)) {
        throw NotFoundFailure('Tag not found in deck');
      }

      final updatedDeck = deck.copyWith(tags: deck.tags.where((id) => id != tagId).toList());
      (await _deckRepository.updateDeck(updatedDeck)).getOrThrow;

      return updatedDeck;
    });
  }
}

final manageDeckTagsUseCaseProvider = Provider<ManageDeckTagsUseCase>((ref) {
  return ManageDeckTagsUseCase(ref.read(deckRepositoryProvider));
});
