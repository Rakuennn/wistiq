import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/data/repositories_Impl/card_repository.dart';
import 'package:wistiq_project/domain/entities/card_entity.dart';
import 'package:wistiq_project/domain/repositories/card_repository.dart';

class CardService {
  final ICardRepository cardRepository;

  CardService({required this.cardRepository});

  Future<CardEntity> fetchCardById(int id) async {
    return await cardRepository.fetchCardById(id);
  }

  Future<List<CardEntity>> fetchCardByIds(List<int> ids) async {
    return await cardRepository.fetchCardByIds(ids);
  }

  Future<CardEntity> createCard(CardEntity card) async {
    await cardRepository.createCard(card);
    return card;
  }
}

final cardServiceProvider = Provider<CardService>((ref) {
  final repo = ref.watch(cardRepositoryProvider);
  return CardService(cardRepository: repo);
});
