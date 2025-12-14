import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/logging/app_logger.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/domain/entities/deck_entity.dart';
import 'package:wistiq_project/src/core/errors/domain/domain_error.dart';
import 'package:wistiq_project/src/data/repositories/deck/deck_repository.dart';
import 'package:wistiq_project/src/data/repositories/deck/deck_repository_hive.dart';

class ManageDeckTagsUseCase {
  final DeckRepository _deckRepository;

  ManageDeckTagsUseCase(this._deckRepository);

  Future<Result<DeckEntity, DomainError>> addTag({required int deckId, required int tagId}) async {
    AppLogger.useCase('ManageDeckTagsUseCase.addTag', params: {'deckId': deckId, 'tagId': tagId});

    try {
      final deck = await _deckRepository.fetchDeckById(deckId);

      if (deck.tags.contains(tagId)) {
        return Result.failure(
          ConflictError(resource: 'Tag', message: 'Tag already exists in deck'),
        );
      }

      final updatedDeck = deck.copyWith(tags: [...deck.tags, tagId]);
      await _deckRepository.updateDeck(updatedDeck);

      AppLogger.info('Tag added to deck', tag: 'ManageDeckTagsUseCase');
      return Result.success(updatedDeck);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to add tag to deck',
        tag: 'ManageDeckTagsUseCase',
        error: e,
        stackTrace: stackTrace,
      );
      return Result.failure(UnexpectedError(message: 'Failed to add tag', originalError: e));
    }
  }

  Future<Result<DeckEntity, DomainError>> removeTag({
    required int deckId,
    required int tagId,
  }) async {
    AppLogger.useCase(
      'ManageDeckTagsUseCase.removeTag',
      params: {'deckId': deckId, 'tagId': tagId},
    );

    try {
      final deck = await _deckRepository.fetchDeckById(deckId);

      if (!deck.tags.contains(tagId)) {
        return Result.failure(NotFoundError(resource: 'Tag in deck', id: tagId));
      }

      final updatedDeck = deck.copyWith(tags: deck.tags.where((id) => id != tagId).toList());
      await _deckRepository.updateDeck(updatedDeck);

      AppLogger.info('Tag removed from deck', tag: 'ManageDeckTagsUseCase');
      return Result.success(updatedDeck);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to remove tag from deck',
        tag: 'ManageDeckTagsUseCase',
        error: e,
        stackTrace: stackTrace,
      );
      return Result.failure(UnexpectedError(message: 'Failed to remove tag', originalError: e));
    }
  }
}

final manageDeckTagsUseCaseProvider = Provider<ManageDeckTagsUseCase>((ref) {
  return ManageDeckTagsUseCase(ref.read(deckRepositoryProvider));
});
