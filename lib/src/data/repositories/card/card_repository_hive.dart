import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_box.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_boxes/_hive_models.dart';
import 'package:wistiq_project/src/data/mappers/card_hive_mapper.dart';
import 'package:wistiq_project/src/domain/entities/card_entity.dart';
import 'package:wistiq_project/src/data/repositories/card/card_repository.dart';

class CardRepositoryHive with HiveErrorHandler implements CardRepository {
  final Box<CardHiveBox> cardBox;

  CardRepositoryHive({required this.cardBox});

  @override
  Future<Result<int, Failure>> createCard(CardEntity card) async {
    return await safeExecute(() => cardBox.add(card.toHive()));
  }

  @override
  Future<Result<void, Failure>> deleteCard(int id) async {
    return await safeExecute(() => cardBox.delete(id));
  }

  @override
  Future<Result<CardEntity, Failure>> fetchCardById(int id) async {
    return await safeExecute(() {
      final card = cardBox.get(id);
      if (card != null) {
        return Future.value(card.toDomain(id));
      } else {
        throw NotFoundFailure('Card not found');
      }
    });
  }

  @override
  Future<Result<List<CardEntity>, Failure>> fetchCardByIds(List<int> ids) async {
    return await safeExecute(() async {
      final cards = <CardEntity>[];
      for (final id in ids) {
        final card = cardBox.get(id);
        if (card != null) {
          cards.add(card.toDomain(id));
        }
      }
      return cards;
    });
  }

  @override
  Future<Result<void, Failure>> updateCard(CardEntity card) async {
    return await safeExecute(() => cardBox.put(card.id, card.toHive()));
  }

  @override
  Future<Result<List<CardEntity>, Failure>> fetchAllCards() async {
    return await safeExecute(() async {
      final cards = <CardEntity>[];
      for (final key in cardBox.keys) {
        final card = cardBox.get(key);
        if (card != null) {
          cards.add(card.toDomain(key as int));
        }
      }
      return cards;
    });
  }
}

final cardRepositoryProvider = Provider<CardRepository>((ref) {
  final box = Hive.box<CardHiveBox>(HiveBox.card);
  return CardRepositoryHive(cardBox: box);
});
