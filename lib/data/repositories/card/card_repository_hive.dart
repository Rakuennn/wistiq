import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:wistiq_project/core/logging/app_logger.dart';
import 'package:wistiq_project/data/service/local/hive/hive_box.dart';
import 'package:wistiq_project/data/service/local/hive/hive_boxes/_hive_models.dart';
import 'package:wistiq_project/data/mappers/card_hive_mapper.dart';
import 'package:wistiq_project/domain/entities/card_entity.dart';
import 'package:wistiq_project/data/repositories/card/card_repository.dart';

class CardRepository extends ICardRepository {
  final Box<CardHiveBox> cardBox;

  CardRepository({required this.cardBox});

  @override
  Future<int> createCard(CardEntity card) async {
    AppLogger.repository('CardRepository', 'createCard');
    return await cardBox.add(card.toHive());
  }

  @override
  Future<void> deleteCard(int id) async {
    AppLogger.repository('CardRepository', 'deleteCard', id: id);
    await cardBox.delete(id);
  }

  @override
  Future<CardEntity> fetchCardById(int id) async {
    AppLogger.repository('CardRepository', 'fetchCardById', id: id);
    final card = cardBox.get(id);
    if (card != null) {
      return Future.value(card.toDomain(id));
    } else {
      throw Exception('Card not found');
    }
  }

  @override
  Future<List<CardEntity>> fetchCardByIds(List<int> ids) async {
    AppLogger.repository('CardRepository', 'fetchCardByIds');
    final cards = <CardEntity>[];
    for (final id in ids) {
      final card = cardBox.get(id);
      if (card != null) {
        cards.add(card.toDomain(id));
      }
    }
    return cards;
  }

  @override
  Future<void> updateCard(CardEntity card) async {
    AppLogger.repository('CardRepository', 'updateCard', id: card.id);
    await cardBox.put(card.id, card.toHive());
  }

  @override
  Future<List<CardEntity>> fetchAllCards() async {
    AppLogger.repository('CardRepository', 'fetchAllCards');
    final cards = <CardEntity>[];
    for (final key in cardBox.keys) {
      final card = cardBox.get(key);
      if (card != null) {
        cards.add(card.toDomain(key as int));
      }
    }
    return cards;
  }
}

final cardRepositoryProvider = Provider<ICardRepository>((ref) {
  final box = Hive.box<CardHiveBox>(HiveBox.card);
  return CardRepository(cardBox: box);
});
