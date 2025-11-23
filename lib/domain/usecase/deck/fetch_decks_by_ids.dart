import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/data/repositories_Impl/deck_repository.dart';
import 'package:wistiq_project/domain/entities/deck_entity.dart';
import 'package:wistiq_project/domain/repositories/deck_repository.dart';

class FetchDecksByIds {
  final IDeckRepository deckRepository;

  FetchDecksByIds({required this.deckRepository});

  Future<List<DeckEntity>> call(List<int> deckIds) async {
    return deckRepository.fetchDecksByIds(deckIds);
  }
}

final fetchDecksByIdsProvider = Provider<FetchDecksByIds>((ref) {
  final deckRepository = ref.watch(deckRepositoryProvider);
  return FetchDecksByIds(deckRepository: deckRepository);
});