import 'package:equatable/equatable.dart';
import 'package:wistiq_project/src/core/enum/card_status.dart';

class DeckCardPreferenceEntity extends Equatable {
  final String deckId;
  final String cardId;
  final DateTime lastReviewAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDeleted;

  const DeckCardPreferenceEntity({
    required this.deckId,
    required this.cardId,
    required this.lastReviewAt,
    required this.createdAt,
    required this.updatedAt,
    required this.isDeleted,
  });

  DeckCardPreferenceEntity copyWith({
    String? deckId,
    String? cardId,
    CardStatus? status,
    DateTime? lastReviewAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isDeleted,
  }) {
    return DeckCardPreferenceEntity(
      deckId: deckId ?? this.deckId,
      cardId: cardId ?? this.cardId,
      lastReviewAt: lastReviewAt ?? this.lastReviewAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }

  @override
  List<Object?> get props => [deckId, cardId, lastReviewAt, createdAt, updatedAt, isDeleted];
}
