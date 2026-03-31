import 'package:wistiq_project/src/domain/entity/collection_added_deck_entity.dart';

class CollectionAddedDeckModel extends CollectionAddedDeckEntity {
  const CollectionAddedDeckModel({
    required super.deckId,
    required super.deckName,
    required super.ownerId,
    required super.isAdded,
    required super.isFavorite,
  });

  factory CollectionAddedDeckModel.fromMap(Map<String, dynamic> map) {
    return CollectionAddedDeckModel(
      deckId: map['deckId'] as String,
      deckName: map['deckName'] as String,
      ownerId: map['ownerId'] as String,
      isAdded: (map['isAdded'] as int) == 1,
      isFavorite: (map['isFavorite'] as int) == 1,
    );
  }

  CollectionAddedDeckEntity toEntity() {
    return CollectionAddedDeckEntity(
      deckId: deckId,
      deckName: deckName,
      ownerId: ownerId,
      isAdded: isAdded,
      isFavorite: isFavorite,
    );
  }
}
