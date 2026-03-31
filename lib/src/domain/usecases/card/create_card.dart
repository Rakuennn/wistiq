import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:wistiq_project/src/core/enum/card_status.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repository/card/card_repository.dart';
import 'package:wistiq_project/src/data/repository/card/card_repository_sqflite.dart';
import 'package:wistiq_project/src/domain/entity/card_entity.dart';
import 'package:wistiq_project/src/domain/validators/card_validator.dart';

class CreateCard {
  final CardRepository cardRepository;

  CreateCard({required this.cardRepository});

  Future<Result<void, Failure>> call(String front, String back) {
    return usecaseSafeExecute(() async {
      CardValidator.validateFront(front);
      CardValidator.validateBack(back);

      final uuid = const Uuid().v4();
      final newCard = CardEntity(
        id: uuid,
        front: front,
        back: back,
        hint: '',
        status: CardStatus.ToLearn,
        isFavorite: false,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        isDeleted: false,
      );
      (await cardRepository.createCard(newCard)).getOrThrow;
    });
  }
}

final createCardProvider = Provider(
  (ref) => CreateCard(cardRepository: ref.read(cardRepositoryProvider)),
);
