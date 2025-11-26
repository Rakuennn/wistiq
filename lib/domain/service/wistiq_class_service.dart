import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/Enum/visibility_level.dart';
import 'package:wistiq_project/core/models/_models.dart';
import 'package:wistiq_project/data/repositories_Impl/wistiq_class_repository.dart';
import 'package:wistiq_project/domain/entities/wistiq_class_entity.dart';
import 'package:wistiq_project/domain/repositories/wistiq_class_repository.dart';

class WistiqClassService {
  final IWistiqClassRepository _wistiqClassRepository;

  WistiqClassService(this._wistiqClassRepository);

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

  Future<void> addWtqDeck({required int wtqId, required int deckId}) async {
    final wistiqClass = await _wistiqClassRepository.fetchWistiqClassById(wtqId);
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

  Future<void> removeWtqDeck({required int deckId, required int wtqId}) async {
    final wistiqClass = await _wistiqClassRepository.fetchWistiqClassById(wtqId);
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

  Future<DeckEnrollmentModel> toggleFavorite({required int deckId, required int wtqId}) async {
    final wistiqClass = await _wistiqClassRepository.fetchWistiqClassById(wtqId);
    if (wistiqClass == null) {
      throw Exception('Wistiq class not found');
    }
    final updatedWistiqClass = wistiqClass.copyWith(
      enrolledDecks: wistiqClass.enrolledDecks
          .where((element) => element.deckId == deckId)
          .map((element) => element.copyWith(isFavorite: !element.isFavorite))
          .toList(),
    );
    await _wistiqClassRepository.updateWistiqClass(updatedWistiqClass);
    return updatedWistiqClass.enrolledDecks.firstWhere((element) => element.deckId == deckId);
  }
}

final wistiqClassServiceProvider = Provider<WistiqClassService>((ref) {
  return WistiqClassService(ref.read(wistiqClassRepositoryProvider));
});
