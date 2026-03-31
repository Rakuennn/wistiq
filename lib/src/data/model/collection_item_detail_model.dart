import 'package:wistiq_project/src/data/service/sqflite/table/_table.dart';
import 'package:wistiq_project/src/domain/entity/collection_item_detail_entity.dart';

class CollectionItemDetailModel extends CollectionItemDetailEntity {
  const CollectionItemDetailModel({
    required super.deckId,
    required super.deckName,
    required super.isFavorite,
    required super.totalCardCount,
    required super.progress,
  });

  factory CollectionItemDetailModel.fromMap(Map<String, dynamic> map) {
    return CollectionItemDetailModel(
      deckId: map[CollectionItemTable.deckId] as String,
      deckName: map[DeckTable.deckName] as String,
      isFavorite: (map[DeckTable.isFavorite] as int) == 1,
      totalCardCount: (map['total_card_count'] as int?) ?? 0,
      progress: map[CollectionItemTable.progress] as int,
    );
  }

  CollectionItemDetailEntity toEntity() {
    return CollectionItemDetailEntity(
      deckId: deckId,
      deckName: deckName,
      isFavorite: isFavorite,
      totalCardCount: totalCardCount,
      progress: progress,
    );
  }
}
