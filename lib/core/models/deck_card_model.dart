import 'package:wistiq_project/core/constants/Enum/card_status.dart';

class DeckCardModel {
  final int cardId;
  final CardStatus cardStatus;
  final DateTime lastReviewedAt;
  final DateTime nextReviewedAt;
  final bool isFavorite;

  DeckCardModel({
    required this.cardId,
    required this.cardStatus,
    required this.lastReviewedAt,
    required this.nextReviewedAt,
    required this.isFavorite,
  });
}
