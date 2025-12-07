import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/enum/visibility_level.dart';
import 'package:wistiq_project/core/models/_models.dart';
import 'package:wistiq_project/data/repositories_Impl/deck_repository.dart';
import 'package:wistiq_project/data/repositories_Impl/wistiq_class_repository.dart';
import 'package:wistiq_project/domain/entities/deck_entity.dart';

import 'package:wistiq_project/domain/entities/wistiq_class_entity.dart';
import 'package:wistiq_project/domain/repositories/deck_repository.dart';
import 'package:wistiq_project/domain/repositories/wistiq_class_repository.dart';

class WistiqClassService {
  final IWistiqClassRepository _wistiqClassRepository;
  final IDeckRepository _deckRepository;

  WistiqClassService(this._wistiqClassRepository, this._deckRepository);

  Future<int> createWistiqClass({required String className, required int ownerId}) async {
    final wtqClass = WistiqClassEntity(
      id: -1,
      ownerId: ownerId,
      tags: [],
      className: className,
      visibilityLevel: VisibilityLevel.PRIVATE,
      enrolledDecks: [],
    );
    return await _wistiqClassRepository.createWistiqClass(wtqClass);
  }

  Future<void> deleteWistiqClass({required int classId}) async {
    await _wistiqClassRepository.deleteWistiqClass(classId);
  }

  Future<WistiqClassEntity> fetchWistiqClassById(int id) async {
    final result = await _wistiqClassRepository.fetchWistiqClassById(id);
    if (result == null) {
      throw Exception('Class not found');
    }
    return result;
  }

  Future<List<WistiqClassEntity>> fetchWistiqClasses() async {
    return await _wistiqClassRepository.fetchWistiqClasses();
  }

  Future<void> updateWistiqClass(WistiqClassEntity wtqClass) async {
    await _wistiqClassRepository.updateWistiqClass(wtqClass);
  }

  Future<List<DeckEntity>> fetchDecksForWtqClass(int wtqClassId) async {
    final wtqClass = await fetchWistiqClassById(wtqClassId);
    final wtqClassDecksIds = wtqClass.enrolledDecks.map((e) => e.deckId).toList();
    final fetchDecks = await _deckRepository.fetchDecksByIds(wtqClassDecksIds);
    return fetchDecks;
  }

  Future<void> addTagToWtqClass({required int wtqClassId, required int tagId}) async {
    final currentWtqClass = await fetchWistiqClassById(wtqClassId);
    if (currentWtqClass.tags.contains(tagId)) return;

    final newTags = [...currentWtqClass.tags, tagId];
    final updatedWtqClass = currentWtqClass.copyWith(tags: newTags);

    await _wistiqClassRepository.updateWistiqClass(updatedWtqClass);
  }

  Future<void> removeTagFromWtqClass({required int wtqClassId, required int tagId}) async {
    final currentWtqClass = await fetchWistiqClassById(wtqClassId);
    if (!currentWtqClass.tags.contains(tagId)) return;

    final newTags = currentWtqClass.tags.where((id) => id != tagId).toList();
    final updatedWtqClass = currentWtqClass.copyWith(tags: newTags);

    await _wistiqClassRepository.updateWistiqClass(updatedWtqClass);
  }

  Future<void> addWtqDeck({required int wtqClassId, required int deckId}) async {
    final wistiqClass = await _wistiqClassRepository.fetchWistiqClassById(wtqClassId);
    if (wistiqClass == null) {
      throw Exception('Wistiq class not found');
    }

    final newDeck = DeckEnrollmentModel(
      progress: 0,
      lastReviewedAt: DateTime.now(),
      deckId: deckId,
      isFavorite: false,
    );

    final addNewDeckToWistiqClass = wistiqClass.copyWith(
      enrolledDecks: [...wistiqClass.enrolledDecks, newDeck],
    );

    await _wistiqClassRepository.updateWistiqClass(addNewDeckToWistiqClass);
  }

  Future<void> removeWtqDeck({required int deckId, required int wtqClassId}) async {
    final wistiqClass = await _wistiqClassRepository.fetchWistiqClassById(wtqClassId);
    if (wistiqClass == null) {
      throw Exception('Wistiq class not found');
    }
    final updatedWistiqClass = wistiqClass.copyWith(
      enrolledDecks: wistiqClass.enrolledDecks
          .where((element) => element.deckId != deckId)
          .toList(),
    );
    await _wistiqClassRepository.updateWistiqClass(updatedWistiqClass);
  }

  Future<void> createAndAddDeck({
    required int wtqClassId,
    required String deckName,
    required int ownerId,
  }) async {
    final newDeck = DeckEntity(
      id: -1,
      ownerId: ownerId,
      deckName: deckName,
      deckCards: [],
      tags: [],
      visibilityLevel: VisibilityLevel.PRIVATE,
    );
    final newDeckId = await _deckRepository.createDeck(newDeck);
    await addWtqDeck(wtqClassId: wtqClassId, deckId: newDeckId);
  }

  Future<DeckEnrollmentModel> toggleFavorite({required int deckId, required int wtqClassId}) async {
    final wistiqClass = await _wistiqClassRepository.fetchWistiqClassById(wtqClassId);
    if (wistiqClass == null) {
      throw Exception('Wistiq class not found');
    }
    final updatedDecks = wistiqClass.enrolledDecks.map((deck) {
      if (deck.deckId == deckId) {
        return deck.copyWith(isFavorite: !deck.isFavorite);
      }
      return deck;
    }).toList();

    final updatedWistiqClass = wistiqClass.copyWith(enrolledDecks: updatedDecks);
    await _wistiqClassRepository.updateWistiqClass(updatedWistiqClass);
    return updatedWistiqClass.enrolledDecks.firstWhere((element) => element.deckId == deckId);
  }
}

final wistiqClassServiceProvider = Provider<WistiqClassService>((ref) {
  return WistiqClassService(
    ref.read(wistiqClassRepositoryProvider),
    ref.read(deckRepositoryProvider),
  );
});
