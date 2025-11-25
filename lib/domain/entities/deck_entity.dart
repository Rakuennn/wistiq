import 'package:flutter/material.dart';
import 'package:wistiq_project/core/Enum/visibility_level.dart';
import 'package:wistiq_project/core/models/deck_card_model.dart';

@immutable
class DeckEntity {
  final int id;
  final int ownerId;
  final String deckName;
  final List<DeckCardModel> deckCards;
  final List<int> tags;
  final VisibilityLevel visibilityLevel;

  const DeckEntity({
    required this.id,
    required this.ownerId,
    required this.deckName,
    required this.deckCards,
    required this.tags,
    required this.visibilityLevel,
  });
}
