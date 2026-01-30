import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:wistiq_project/src/core/enum/visibility_level.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repository/collection/collection_repository.dart';
import 'package:wistiq_project/src/data/repository/collection/collection_repository_sqflite.dart';
import 'package:wistiq_project/src/data/repository/user/user_repository.dart';
import 'package:wistiq_project/src/data/repository/user/user_repository_hive.dart';
import 'package:wistiq_project/src/domain/entity/collection_entity.dart';
import 'package:wistiq_project/src/domain/validators/collection_validator.dart';
  
class CreateCollection {
  final CollectionRepository collectionRepository;
  final UserRepository userRepository;

  CreateCollection(this.collectionRepository, this.userRepository);

  Future<Result<String, Failure>> call({required String name}) async {
    return usecaseSafeExecute(() async {
      (CollectionValidator.validateCollectionName(name)).getOrThrow;

      final user = (await userRepository.getFirstUser()).getOrThrow;
      if (user == null) {
        throw NotFoundFailure('User not found');
      }

      final uuid = const Uuid().v4();
      final newCollection = CollectionEntity(
        id: uuid,
        ownerId: user.id,
        name: name,
        visibilityLevel: VisibilityLevel.PRIVATE,
        isFavorite: false,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        isDeleted: false,
      );
      (await collectionRepository.createCollection(newCollection)).getOrThrow;
      return uuid;
    });
  }
}

final createCollectionProvider = Provider<CreateCollection>((ref) {
  return CreateCollection(ref.read(collectionRepositoryProvider), ref.read(userRepositoryProvider));
});
