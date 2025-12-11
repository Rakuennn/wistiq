import 'package:wistiq_project/src/domain/entities/deck_entity.dart';

abstract class DeckRepository {
  Future<int> createDeck(DeckEntity deck);
  Future<List<DeckEntity>> fetchDecksByIds(List<int> deckIds);
  Future<DeckEntity> fetchDeckById(int deckId);
  Future<void> updateDeck(DeckEntity deck);
}
