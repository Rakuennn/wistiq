import 'package:wistiq_project/src/data/service/local/hive/hive_boxes/deck_hb.dart';
import 'package:wistiq_project/src/domain/entities/deck_entity.dart';

extension DeckHiveMapper on DeckHiveBox {
  DeckEntity toDomain() {
    return DeckEntity(
      id: key as int,
      ownerId: ownerId,
      tags: tags,
      deckName: deckName,
      visibilityLevel: visibilityLevel,
      deckCards: deckCards,
    );
  }
}

extension DeckEntityToHiveMapper on DeckEntity {
  DeckHiveBox toHive() {
    return DeckHiveBox(
      ownerId: ownerId,
      tags: tags,
      deckName: deckName,
      visibilityLevel: visibilityLevel,
      deckCards: deckCards,
    );
  }
}
