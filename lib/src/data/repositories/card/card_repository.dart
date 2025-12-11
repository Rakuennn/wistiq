import 'package:wistiq_project/src/domain/entities/card_entity.dart';

abstract class CardRepository {
  Future<int> createCard(CardEntity card);
  Future<void> deleteCard(int id);
  Future<List<CardEntity>> fetchAllCards();
  Future<CardEntity> fetchCardById(int id);
  Future<List<CardEntity>> fetchCardByIds(List<int> ids);
  Future<void> updateCard(CardEntity card);
}
