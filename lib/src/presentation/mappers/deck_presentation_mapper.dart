import 'package:wistiq_project/src/domain/entities/deck_entity.dart';
import 'package:wistiq_project/src/presentation/state_controller/deck/model/deck_controller_model.dart';

extension DeckPresentationMapper on DeckEntity {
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
