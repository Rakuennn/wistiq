import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/enum/card_status.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repository/card/card_repository.dart';
import 'package:wistiq_project/src/data/repository/card/card_repository_sqflite.dart';
import 'package:wistiq_project/src/data/repository/collection/collection_repository.dart';
import 'package:wistiq_project/src/data/repository/collection/collection_repository_sqflite.dart';
import 'package:wistiq_project/src/data/repository/user/user_repository.dart';
import 'package:wistiq_project/src/data/repository/user/user_repository_hive.dart';
import 'package:wistiq_project/src/presentation/collection/provider/collection/collection_state.dart';

class GetCollectionBodyById {
  final CollectionRepository collectionRepository;
  final UserRepository userRepository;
  final CardRepository cardRepository;

  GetCollectionBodyById(this.collectionRepository, this.userRepository, this.cardRepository);

  Future<Result<CollectionState, Failure>> call(String collectionId) {
    return usecaseSafeExecute(() async {
      final collection = (await collectionRepository.getCollectionByID(
        collectionId,
      )).getOrThrow;

      final user = (await userRepository.getUserById(
        collection.ownerId,
      )).getOrThrow;

      final newCount = (await cardRepository.getCardStatusCountByCollectionId(
        collection.id,
        CardStatus.ToLearn,
      )).getOrThrow;

      final learnedCount = (await cardRepository.getCardStatusCountByCollectionId(
        collection.id,
        CardStatus.Learned,
      )).getOrThrow;

      final masteredCount = (await cardRepository.getCardStatusCountByCollectionId(
        collection.id,
        CardStatus.Mastered,
      )).getOrThrow;

      return CollectionState(
        name: collection.name,
        author: user.name,
        newCount: _countLimit(newCount),
        learnedCount: _countLimit(learnedCount),
        masteredCount: _countLimit(masteredCount),
        isFavorite: collection.isFavorite,
      );
    });
  }

    String _countLimit(int count) {
    return count > 999 ? '999+' : count.toString();
  }
}

final getCollectionBodyByIdProvider = Provider<GetCollectionBodyById>((ref) {
  final collectionRepository = ref.read(collectionRepositoryProvider);
  final userRepository = ref.read(userRepositoryProvider);
  final cardRepository = ref.read(cardRepositoryProvider);
  return GetCollectionBodyById(collectionRepository, userRepository, cardRepository);
});