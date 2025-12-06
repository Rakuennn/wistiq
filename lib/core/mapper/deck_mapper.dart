import 'package:wistiq_project/data/hive/hive_boxes/_hive_models.dart';
import 'package:wistiq_project/domain/entities/deck_entity.dart';
import 'package:wistiq_project/presentation/state_controller/deck/model/deck_controller_model.dart';

extension DeckEntityMapper on DeckEntity {
  DeckHiveBox toHiveModel() {
    return DeckHiveBox(
      ownerId: ownerId,
      tags: tags,
      deckName: deckName,
      visibilityLevel: visibilityLevel,
      deckCards: deckCards,
    );
  }

  DeckControllerModel toControllerModel() {
    return DeckControllerModel(
      id: id,
      ownerId: ownerId,
      deckName: deckName,
      visibilityLevel: visibilityLevel,
      deckCards: deckCards,
      tags: tags,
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
