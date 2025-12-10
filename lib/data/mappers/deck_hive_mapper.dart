import 'package:wistiq_project/data/service/local/hive/hive_boxes/deck_hb.dart';
import 'package:wistiq_project/domain/entities/deck_entity.dart';

/// Mapper extensions for converting between DeckHiveBox and DeckEntity
///
/// This file contains ONLY Hive <-> Entity mappings.
/// For Entity -> ControllerModel mappings, see `presentation/mappers/`

extension DeckHiveMapper on DeckHiveBox {
  /// Converts a DeckHiveBox to a DeckEntity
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
  /// Converts a DeckEntity to a DeckHiveBox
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
