import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:wistiq_project/src/core/logging/app_logger.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_box.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_boxes/_hive_models.dart';
import 'package:wistiq_project/src/data/mappers/card_hive_mapper.dart';
import 'package:wistiq_project/src/domain/entities/card_entity.dart';
import 'package:wistiq_project/src/data/repositories/card/card_repository.dart';

class CardRepositoryHive extends CardRepository {
  final Box<CardHiveBox> cardBox;

  CardRepositoryHive({required this.cardBox});

  @override
  Future<int> createCard(CardEntity card) async {
    AppLogger.repository('CardRepositoryHive', 'createCard');
    return await cardBox.add(card.toHive());
  }

  @override
  Future<void> deleteCard(int id) async {
    AppLogger.repository('CardRepositoryHive', 'deleteCard', id: id);
    await cardBox.delete(id);
  }

  @override
  Future<CardEntity> fetchCardById(int id) async {
    AppLogger.repository('CardRepositoryHive', 'fetchCardById', id: id);
    final card = cardBox.get(id);
    if (card != null) {
      return Future.value(card.toDomain(id));
    } else {
      throw Exception('Card not found');
    }
  }

  @override
  Future<List<CardEntity>> fetchCardByIds(List<int> ids) async {
    AppLogger.repository('CardRepositoryHive', 'fetchCardByIds');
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
    AppLogger.repository('CardRepositoryHive', 'updateCard', id: card.id);
    await cardBox.put(card.id, card.toHive());
  }

  @override
  Future<List<CardEntity>> fetchAllCards() async {
    AppLogger.repository('CardRepositoryHive', 'fetchAllCards');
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

final cardRepositoryProvider = Provider<CardRepository>((ref) {
  final box = Hive.box<CardHiveBox>(HiveBox.card);
  return CardRepositoryHive(cardBox: box);
});
