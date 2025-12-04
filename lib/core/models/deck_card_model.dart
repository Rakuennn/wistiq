import 'package:wistiq_project/core/enum/card_status.dart';

class DeckCardModel {
  final int cardId;
  final CardStatus cardStatus;
  final DateTime lastReviewedAt;
  final DateTime nextReviewedAt;
  final int interval;
  final double easeFactor;
  final bool isFavorite;

  DeckCardModel({
    required this.cardId,
    required this.cardStatus,
    required this.lastReviewedAt,
    required this.nextReviewedAt,
    this.interval = 0,
    this.easeFactor = 2.5,
    required this.isFavorite,
  });
}
