import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/Enum/visibility_level.dart';
import 'package:wistiq_project/data/repositories_Impl/deck_repository.dart';
import 'package:wistiq_project/domain/entities/deck_entity.dart';
import 'package:wistiq_project/domain/repositories/deck_repository.dart';

class DeckService {
  final IDeckRepository _deckRepository;

  DeckService(this._deckRepository);

  Future<int> createDeck({required String newDeckName, required int ownerId}) async {
    DeckEntity newDeck = DeckEntity(
      id: -1,
      ownerId: ownerId,
      deckName: newDeckName,
      deckCards: [],
      tags: [],
      visibilityLevel: VisibilityLevel.PRIVATE,
    );
    return _deckRepository.createDeck(newDeck);
  }

  Future<DeckEntity> fetchDeckById(int deckId) async {
    return _deckRepository.fetchDeckById(deckId);
  }

  Future<List<DeckEntity>> fetchDecksByIds(List<int> deckIds) async {
    return _deckRepository.fetchDecksByIds(deckIds);
  }

  Future<void> updateDeck(DeckEntity deck) async {
    return _deckRepository.updateDeck(deck);
  }

  Future<DeckEntity> addTagToDeck(int deckId, int tagId) async {
    DeckEntity deck = await fetchDeckById(deckId);
    deck.tags.add(tagId);
    await _deckRepository.updateDeck(deck);
    return deck;
  }

  Future<DeckEntity> removeTagFromDeck(int deckId, int tagId) async {
    DeckEntity deck = await fetchDeckById(deckId);
    deck.tags.remove(tagId);
    await _deckRepository.updateDeck(deck);
    return deck;
  }
}

final deckServiceProvider = Provider<DeckService>((ref) {
  return DeckService(ref.read(deckRepositoryProvider));
});
