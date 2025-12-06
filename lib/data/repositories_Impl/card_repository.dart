import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:wistiq_project/data/hive/hive_box.dart';
import 'package:wistiq_project/data/hive/hive_boxes/_hive_models.dart';
import 'package:wistiq_project/core/mapper/card_mapper.dart';
import 'package:wistiq_project/domain/entities/card_entity.dart';
import 'package:wistiq_project/domain/repositories/card_repository.dart';

class CardRepository extends ICardRepository {
  final Box<CardHiveBox> cardBox;

  CardRepository({required this.cardBox});

  @override
  Future<int> createCard(CardEntity card) async {
    return await cardBox.add(card.toHiveModel());
  }

  @override
  Future<void> deleteCard(int id) async {
    await cardBox.delete(id);
  }

  @override
  Future<CardEntity> fetchCardById(int id) async {
    final card = cardBox.get(id);
    if (card != null) {
      return Future.value(card.toEntityModel());
    } else {
      throw Exception('Deck not found');
    }
  }

  @override
  Future<List<CardEntity>> fetchCardByIds(List<int> ids) async {
    final cards = cardBox.values
        .where((card) => ids.contains(card.key))
        .map((cards) => cards.toEntityModel())
        .toList();
    return cards;
  }

  @override
  Future<void> updateCard(CardEntity card) async {
    await cardBox.put(card.id, card.toHiveModel());
  }

  @override
  Future<List<CardEntity>> fetchAllCards() async {
    return cardBox.values.map((card) => card.toEntityModel()).toList();
  }
}

final cardRepositoryProvider = Provider<ICardRepository>((ref) {
  final box = Hive.box<CardHiveBox>(HiveBox.card);
  return CardRepository(cardBox: box);
});
