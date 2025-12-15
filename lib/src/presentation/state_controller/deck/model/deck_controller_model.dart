import 'package:wistiq_project/src/core/models/enum/visibility_level.dart';
import 'package:wistiq_project/src/core/models/deck_card_model.dart';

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

  DeckControllerModel copyWith({
    int? id,
    int? ownerId,
    String? deckName,
    List<DeckCardModel>? deckCards,
    List<int>? tags,
    VisibilityLevel? visibilityLevel,
  }) {
    return DeckControllerModel(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      deckName: deckName ?? this.deckName,
      deckCards: deckCards ?? this.deckCards,
      tags: tags ?? this.tags,
      visibilityLevel: visibilityLevel ?? this.visibilityLevel,
    );
  }
}
