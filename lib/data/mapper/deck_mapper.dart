import 'package:wistiq_project/data/hive/hive_boxes/_hive_models.dart';
import 'package:wistiq_project/domain/entities/deck_entity.dart';

extension DeckMapper on DeckEntity {
  DeckHiveBox toHiveModel() {
    return DeckHiveBox(
      ownerId: ownerId,
      tags: tags,
      deckName: deckName,
      visibilityLevel: visibilityLevel,
      deckCards: deckCards,
    );
  }
}

extension HiveDeckMapper on DeckHiveBox {
  DeckEntity toDomainModel() {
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
