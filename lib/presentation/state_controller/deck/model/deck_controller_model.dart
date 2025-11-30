import 'package:wistiq_project/core/enum/visibility_level.dart';

class DeckControllerModel {
  final int deckId;
  final String deckName;
  final String authorName;
  final bool isFavorite;
  final VisibilityLevel visibilityLevel;

  DeckControllerModel({
    required this.deckId,
    required this.deckName,
    required this.authorName,
    required this.isFavorite,
    required this.visibilityLevel,
  });
}
