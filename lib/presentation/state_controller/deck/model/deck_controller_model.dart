import 'package:wistiq_project/core/enum/visibility_level.dart';
import 'package:wistiq_project/core/models/deck_card_model.dart';

class DeckControllerModel {
  final int id;
  final int ownerId;
  final String deckName;
  final List<DeckCardModel> deckCards;
  final List<int> tags;
  final VisibilityLevel visibilityLevel;

  const DeckControllerModel({
    required this.id,
    required this.ownerId,
    required this.deckName,
    required this.deckCards,
    required this.tags,
    required this.visibilityLevel,
  });
}
