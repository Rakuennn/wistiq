import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repository/deck/deck_repository.dart';
import 'package:wistiq_project/src/data/repository/deck/deck_repository_sqflite.dart';

class ToggleFavoriteDeck {
  final DeckRepository deckRepository;

  ToggleFavoriteDeck(this.deckRepository);
  Future<Result<void, Failure>> call(String deckId) {
    return deckRepository.toggleFavorite(deckId);
  }
}

final toggleFavoriteDeckProvider = Provider<ToggleFavoriteDeck>((ref) {
  final deckRepository = ref.read(deckRepositoryProvider);
  return ToggleFavoriteDeck(deckRepository);
});
