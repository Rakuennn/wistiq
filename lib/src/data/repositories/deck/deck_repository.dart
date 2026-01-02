import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/domain/entities/deck_entity.dart';

abstract class DeckRepository {
  Future<Result<int, Failure>> createDeck(DeckEntity deck);
  Future<Result<List<DeckEntity>, Failure>> fetchDecksByIds(List<int> deckIds);
  Future<Result<DeckEntity, Failure>> fetchDeckById(int deckId);
  Future<Result<void, Failure>> updateDeck(DeckEntity deck);
}
