import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repository/card/card_repository.dart';
import 'package:wistiq_project/src/data/repository/card/card_repository_sqflite.dart';

class DeleteCard {
  final CardRepository cardRepository;

  DeleteCard({required this.cardRepository});

  Future<Result<void, Failure>> call(String cardId) {
    return cardRepository.deleteCard(cardId);
  }
}

final deleteCardProvider = Provider(
  (ref) => DeleteCard(cardRepository: ref.read(cardRepositoryProvider)),
);