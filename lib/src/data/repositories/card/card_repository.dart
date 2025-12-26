import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/domain/entities/card_entity.dart';

abstract class CardRepository {
  Future<Result<int, Failure>> createCard(CardEntity card);
  Future<void> deleteCard(int id);
  Future<List<CardEntity>> fetchAllCards();
  Future<CardEntity> fetchCardById(int id);
  Future<List<CardEntity>> fetchCardByIds(List<int> ids);
  Future<void> updateCard(CardEntity card);
}
