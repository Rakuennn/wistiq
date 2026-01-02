import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_box.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_boxes/_hive_models.dart';
import 'package:wistiq_project/src/data/mappers/deck_hive_mapper.dart';
import 'package:wistiq_project/src/domain/entities/deck_entity.dart';
import 'package:wistiq_project/src/data/repositories/deck/deck_repository.dart';

class DeckRepositoryHive with HiveErrorHandler implements DeckRepository {
  final Box<DeckHiveBox> deckBox;

  DeckRepositoryHive({required this.deckBox});

  @override
  Future<Result<int, Failure>> createDeck(DeckEntity deck) {
    return safeExecute(() async {
      return deckBox.add(deck.toHive());
    });
  }

  @override
  Future<Result<void, Failure>> updateDeck(DeckEntity deck) async {
    return safeExecute(() async {
      await deckBox.put(deck.id, deck.toHive());
    });
  }

  @override
  Future<Result<DeckEntity, Failure>> fetchDeckById(int deckId) {
    return safeExecute(() async {
      final deck = deckBox.get(deckId);
      if (deck != null) {
        return deck.toDomain();
      } else {
        throw Exception('Deck not found');
      }
    });
  }

  @override
  Future<Result<List<DeckEntity>, Failure>> fetchDecksByIds(List<int> deckIds) {
    return safeExecute(() async {
      final decks = deckBox.values
          .where((deck) => deckIds.contains(deck.key))
          .map((deck) => deck.toDomain())
          .toList();
      return decks;
    });
  }
}

final deckRepositoryProvider = Provider<DeckRepositoryHive>((ref) {
  final box = Hive.box<DeckHiveBox>(HiveBox.deck);
  return DeckRepositoryHive(deckBox: box);
});
