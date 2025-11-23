import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/data/hive/hive_box.dart';
import 'package:wistiq_project/data/hive/hive_boxes/_hive_models.dart';
import 'package:wistiq_project/data/mapper/deck_mapper.dart';
import 'package:wistiq_project/domain/entities/deck_entity.dart';
import 'package:wistiq_project/domain/repositories/deck_repository.dart';

class DeckRepository implements IDeckRepository {
  final Box<DeckHiveBox> deckBox;

  DeckRepository({required this.deckBox});

  @override
  Future<int> createDeck(DeckEntity deck) {
    return Future.value(deckBox.add(deck.toHiveModel()));
  }

  @override
  Future<void> updateDeck(DeckEntity deck) async {
    await deckBox.put(deck.id, deck.toHiveModel());
  }

  @override
  Future<DeckEntity> fetchDeckById(int deckId) {
    final deck = deckBox.get(deckId);
    if (deck != null) {
      return Future.value(deck.toDomainModel());
    } else {
      throw Exception('Deck not found');
    }
  }

  @override
  Future<List<DeckEntity>> fetchDecksByIds(List<int> deckIds) {
    final decks = deckBox.values
        .where((deck) => deckIds.contains(deck.key))
        .map((deck) => deck.toDomainModel())
        .toList();
    return Future.value(decks);
  }
}

final deckRepositoryProvider = Provider<DeckRepository>((ref) {
  final box = Hive.box<DeckHiveBox>(HiveBox.deck);
  return DeckRepository(deckBox: box);
});
