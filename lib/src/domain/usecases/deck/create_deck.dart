import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:wistiq_project/src/core/enum/visibility_level.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repository/deck/deck_repository.dart';
import 'package:wistiq_project/src/data/repository/deck/deck_repository_sqflite.dart';
import 'package:wistiq_project/src/data/repository/user/user_repository.dart';
import 'package:wistiq_project/src/data/repository/user/user_repository_hive.dart';
import 'package:wistiq_project/src/domain/entity/deck_entity.dart';
import 'package:wistiq_project/src/domain/validators/deck_validator.dart';

class CreateDeck {
  final DeckRepository deckRepository;
  final UserRepository userRepository;

  CreateDeck(this.deckRepository, this.userRepository);

  Future<Result<void, Failure>> call(String deckName) {
    return usecaseSafeExecute(() async {
      (DeckValidator.validateDeckName(deckName)).getOrThrow;

      final user = (await userRepository.getFirstUser()).getOrThrow;
      if (user == null) {
        throw NotFoundFailure('User not found');
      }

      final uuid = const Uuid().v4();
      final newDeck = DeckEntity(
        id: uuid,
        ownerId: user.id,
        deckName: deckName,
        isFavorite: false,
        visibilityLevel: VisibilityLevel.PUBLIC,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        isDeleted: false,
      );
      (await deckRepository.createDeck(newDeck)).getOrThrow;
    });
  }
}

final createDeckProvider = Provider(
  (ref) => CreateDeck(ref.read(deckRepositoryProvider), ref.read(userRepositoryProvider)),
);
