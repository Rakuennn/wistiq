import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repository/deck/deck_repository.dart';
import 'package:wistiq_project/src/data/repository/deck/deck_repository_sqflite.dart';

class DeleteDeck {
  final DeckRepository deckRepository;

  DeleteDeck({required this.deckRepository});

  Future<Result<void, Failure>> call(String deckId) {
    return deckRepository.deleteDeck(deckId);
  }
}

final deleteDeckProvider = Provider(
  (ref) => DeleteDeck(deckRepository: ref.read(deckRepositoryProvider)),
);
