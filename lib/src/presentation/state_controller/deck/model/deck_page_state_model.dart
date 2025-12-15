import 'package:wistiq_project/src/core/models/enum/visibility_level.dart';

class DeckPageStateModel {
  final int deckId;
  final String deckName;
  final String authorName;
  final bool isFavorite;
  final VisibilityLevel visibilityLevel;

  DeckPageStateModel({
    required this.deckId,
    required this.deckName,
    required this.authorName,
    required this.isFavorite,
    required this.visibilityLevel,
  });
}
