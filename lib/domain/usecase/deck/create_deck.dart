import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/Enum/visibility_level.dart';
import 'package:wistiq_project/data/repositories_Impl/deck_repository.dart';
import 'package:wistiq_project/domain/entities/deck_entity.dart';
import 'package:wistiq_project/domain/repositories/deck_repository.dart';

class CreateDeck {
  final IDeckRepository deckRepository;

  CreateDeck({required this.deckRepository});

  Future<int> call(String newDeckName, int ownerId) async {
    DeckEntity newDeck = DeckEntity(
      id: -1,
      ownerId: ownerId,
      deckName: newDeckName,
      deckCards: [],
      tags: [],
      visibility: VisibilityLevel.PRIVATE,
    );
    return deckRepository.createDeck(newDeck);
  }
}

final createDeckProvider = Provider<CreateDeck>((ref) {
  final deckRepository = ref.watch(deckRepositoryProvider);
  return CreateDeck(deckRepository: deckRepository);
});
