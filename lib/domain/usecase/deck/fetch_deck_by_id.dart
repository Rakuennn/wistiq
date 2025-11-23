import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/data/repositories_Impl/deck_repository.dart';
import 'package:wistiq_project/domain/entities/deck_entity.dart';
import 'package:wistiq_project/domain/repositories/deck_repository.dart';

class FetchDeckById {
  final IDeckRepository deckRepository;

  FetchDeckById({required this.deckRepository});

  Future<DeckEntity> call(int deckId) async {
    return deckRepository.fetchDeckById(deckId);
  }
}

final fetchDeckByIdProvider = Provider<FetchDeckById>((ref) {
  final deckRepository = ref.watch(deckRepositoryProvider);
  return FetchDeckById(deckRepository: deckRepository);
});