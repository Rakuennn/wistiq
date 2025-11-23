import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/models/_models.dart';
import 'package:wistiq_project/data/repositories_Impl/wistiq_class_repository.dart';
import 'package:wistiq_project/domain/repositories/wistiq_class_repository.dart';

class AddWtqDeck {
  AddWtqDeck(this._iWistiqClassRepository);

  final IWistiqClassRepository _iWistiqClassRepository;

  Future<void> call({required int wtqId, required int deckId}) async {
    final wistiqClass = await _iWistiqClassRepository.fetchWistiqClassById(wtqId);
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

    await _iWistiqClassRepository.updateWistiqClass(addNewDeckToWistiqClass);
  }
}

final addWtqDeckProvider = Provider<AddWtqDeck>((ref) {
  return AddWtqDeck(ref.read(wistiqClassRepositoryProvider));
});
