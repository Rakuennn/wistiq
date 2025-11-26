import 'package:wistiq_project/domain/entities/card_entity.dart';

abstract class ICardRepository {
  Future<void> createCard(CardEntity card);
  Future<void> deleteCard(int id);
  Future<CardEntity> fetchCardById(int id);
  Future<List<CardEntity>> fetchCardByIds(List<int> ids);
  Future<void> updateCard(CardEntity card);
}
