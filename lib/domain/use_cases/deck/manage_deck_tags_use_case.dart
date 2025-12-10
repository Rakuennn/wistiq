import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/logging/app_logger.dart';
import 'package:wistiq_project/core/utils/result.dart';
import 'package:wistiq_project/domain/entities/deck_entity.dart';
import 'package:wistiq_project/core/errors/domain_error.dart';
import 'package:wistiq_project/data/repositories/deck/deck_repository.dart';
import 'package:wistiq_project/data/repositories/deck/deck_repository_hive.dart';

/// Use case for managing deck tags (add/remove)
class ManageDeckTagsUseCase {
  final IDeckRepository _deckRepository;

  ManageDeckTagsUseCase(this._deckRepository);

  /// Adds a tag to a deck
  Future<Result<DeckEntity, DomainError>> addTag({required int deckId, required int tagId}) async {
    AppLogger.useCase('ManageDeckTagsUseCase.addTag', params: {'deckId': deckId, 'tagId': tagId});

    try {
      final deck = await _deckRepository.fetchDeckById(deckId);

      // Check if tag already exists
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

  /// Removes a tag from a deck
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

      // Check if tag exists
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

/// Provider for ManageDeckTagsUseCase
final manageDeckTagsUseCaseProvider = Provider<ManageDeckTagsUseCase>((ref) {
  return ManageDeckTagsUseCase(ref.read(deckRepositoryProvider));
});
