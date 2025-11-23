import 'package:wistiq_project/domain/entities/deck_entity.dart';

abstract class IDeckRepository {
  Future<int> createDeck(DeckEntity deck);
  Future<List<DeckEntity>> fetchDecksByIds(List<int> deckIds);
  Future<DeckEntity> fetchDeckById(int deckId);
  Future<void> updateDeck(DeckEntity deck);
}
