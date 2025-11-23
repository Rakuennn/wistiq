import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/data/repositories_Impl/deck_repository.dart';
import 'package:wistiq_project/domain/entities/deck_entity.dart';
import 'package:wistiq_project/domain/repositories/deck_repository.dart';

class UpdateDeck {
  final IDeckRepository deckRepository;

  UpdateDeck({required this.deckRepository});

  Future<void> call(DeckEntity deck) async {
    return deckRepository.updateDeck(deck);
  }
}

final updateDeckProvider = Provider<UpdateDeck>((ref) {
  final deckRepository = ref.watch(deckRepositoryProvider);
  return UpdateDeck(deckRepository: deckRepository);
});
