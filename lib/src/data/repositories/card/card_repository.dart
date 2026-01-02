import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/domain/entities/card_entity.dart';

abstract class CardRepository {
  Future<Result<int, Failure>> createCard(CardEntity card);
  Future<Result<void, Failure>> deleteCard(int id);
  Future<Result<List<CardEntity>, Failure>> fetchAllCards();
  Future<Result<CardEntity, Failure>> fetchCardById(int id);
  Future<Result<List<CardEntity>, Failure>> fetchCardByIds(List<int> ids);
  Future<Result<void, Failure>> updateCard(CardEntity card);
}
