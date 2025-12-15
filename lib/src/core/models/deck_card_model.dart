import 'package:flutter/foundation.dart';
import 'package:wistiq_project/src/core/models/enum/card_status.dart';

@immutable
class DeckCardModel {
  final int cardId;
  final CardStatus cardStatus;
  final DateTime lastReviewedAt;
  final DateTime nextReviewedAt;
  final int interval;
  final double easeFactor;
  final bool isFavorite;

  const DeckCardModel({
    required this.cardId,
    required this.cardStatus,
    required this.lastReviewedAt,
    required this.nextReviewedAt,
    this.interval = 0,
    this.easeFactor = 2.5,
    required this.isFavorite,
  });

  DeckCardModel copyWith({
    int? cardId,
    CardStatus? cardStatus,
    DateTime? lastReviewedAt,
    DateTime? nextReviewedAt,
    int? interval,
    double? easeFactor,
    bool? isFavorite,
  }) {
    return DeckCardModel(
      cardId: cardId ?? this.cardId,
      cardStatus: cardStatus ?? this.cardStatus,
      lastReviewedAt: lastReviewedAt ?? this.lastReviewedAt,
      nextReviewedAt: nextReviewedAt ?? this.nextReviewedAt,
      interval: interval ?? this.interval,
      easeFactor: easeFactor ?? this.easeFactor,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is DeckCardModel &&
        other.cardId == cardId &&
        other.cardStatus == cardStatus &&
        other.lastReviewedAt == lastReviewedAt &&
        other.nextReviewedAt == nextReviewedAt &&
        other.interval == interval &&
        other.easeFactor == easeFactor &&
        other.isFavorite == isFavorite;
  }

  @override
  int get hashCode {
    return cardId.hashCode ^
        cardStatus.hashCode ^
        lastReviewedAt.hashCode ^
        nextReviewedAt.hashCode ^
        interval.hashCode ^
        easeFactor.hashCode ^
        isFavorite.hashCode;
  }
}
