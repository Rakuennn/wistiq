import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:wistiq_project/src/core/enum/visibility_level.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repository/collection_item/collection_item_repository.dart';
import 'package:wistiq_project/src/data/repository/collection_item/collection_item_repository_sqflite.dart';
import 'package:wistiq_project/src/data/repository/deck/deck_repository.dart';
import 'package:wistiq_project/src/data/repository/deck/deck_repository_sqflite.dart';
import 'package:wistiq_project/src/data/repository/user/user_repository.dart';
import 'package:wistiq_project/src/data/repository/user/user_repository_hive.dart';
import 'package:wistiq_project/src/domain/entity/collection_item_entity.dart';
import 'package:wistiq_project/src/domain/entity/deck_entity.dart';
import 'package:wistiq_project/src/domain/validators/deck_validator.dart';

class CreateDeckInCollection {
  final DeckRepository deckRepository;
  final UserRepository userRepository;
  final CollectionItemRepository collectionItemRepository;

  CreateDeckInCollection(
    this.deckRepository,
    this.userRepository,
    this.collectionItemRepository,
  );

  Future<Result<void, Failure>> call({
    required String collectionId,
    required String deckName,
  }) {
    return usecaseSafeExecute(() async {
      (DeckValidator.validateDeckName(deckName)).getOrThrow;

      final user = (await userRepository.getFirstUser()).getOrThrow;
      if (user == null) {
        throw NotFoundFailure('User not found');
      }

      final deckId = const Uuid().v4();
      final now = DateTime.now();

      final newDeck = DeckEntity(
        id: deckId,
        ownerId: user.id,
        deckName: deckName,
        isFavorite: false,
        visibilityLevel: VisibilityLevel.PUBLIC,
        createdAt: now,
        updatedAt: now,
        isDeleted: false,
      );
      (await deckRepository.createDeck(newDeck)).getOrThrow;

      final newCollectionItem = CollectionItemEntity(
        collectionId: collectionId,
        deckId: deckId,
        progress: 0,
        lastReviewAt: now,
        createdAt: now,
        updatedAt: now,
        isDeleted: false,
      );
      (await collectionItemRepository.createCollectionItem(
        newCollectionItem,
      )).getOrThrow;
    });
  }
}

final createDeckInCollectionProvider = Provider((ref) {
  return CreateDeckInCollection(
    ref.read(deckRepositoryProvider),
    ref.read(userRepositoryProvider),
    ref.read(collectionItemRepositoryProvider),
  );
});
