import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/data/repositories_Impl/wistiq_class_repository.dart';
import 'package:wistiq_project/domain/repositories/wistiq_class_repository.dart';

class RemoveWtqDeck {
  final IWistiqClassRepository _iWistiqClassRepository;

  RemoveWtqDeck(this._iWistiqClassRepository);

  Future<void> call({required int deckId, required int wtqId}) async {
    final wistiqClass = await _iWistiqClassRepository.fetchWistiqClassById(wtqId);
    if (wistiqClass == null) {
      throw Exception('Wistiq class not found');
    }
    final updatedWistiqClass = wistiqClass.copyWith(
      enrolledDecks: wistiqClass.enrolledDecks
          .where((element) => element.deckId != deckId)
          .toList(),
    );
    await _iWistiqClassRepository.updateWistiqClass(updatedWistiqClass);
  }
}

final removeWtqDeckProvider = Provider<RemoveWtqDeck>((ref) {
  return RemoveWtqDeck(ref.read(wistiqClassRepositoryProvider));
});
