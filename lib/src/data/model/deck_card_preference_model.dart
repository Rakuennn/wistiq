import 'package:wistiq_project/src/data/service/sqflite/table/_table.dart';
import 'package:wistiq_project/src/domain/entity/deck_card_preference_entity.dart';

class DeckCardPreferenceModel extends DeckCardPreferenceEntity {
  const DeckCardPreferenceModel({
    required super.deckId,
    required super.cardId,
    required super.lastReviewAt,
    required super.createdAt,
    required super.updatedAt,
    required super.isDeleted,
  });

  factory DeckCardPreferenceModel.fromMap(Map<String, dynamic> map) {
    return DeckCardPreferenceModel(
      deckId: map[DeckCardPreferencesTable.deckId] as String,
      cardId: map[DeckCardPreferencesTable.cardId] as String,
      lastReviewAt: DateTime.parse(map[DeckCardPreferencesTable.lastReviewAt] as String),
      createdAt: DateTime.parse(map[DeckCardPreferencesTable.createdAt] as String),
      updatedAt: DateTime.parse(map[DeckCardPreferencesTable.updatedAt] as String),
      isDeleted: map[DeckCardPreferencesTable.isDeleted] as int == 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      DeckCardPreferencesTable.deckId: deckId,
      DeckCardPreferencesTable.cardId: cardId,
      DeckCardPreferencesTable.lastReviewAt: lastReviewAt.toIso8601String(),
      DeckCardPreferencesTable.createdAt: createdAt.toIso8601String(),
      DeckCardPreferencesTable.updatedAt: updatedAt.toIso8601String(),
      DeckCardPreferencesTable.isDeleted: isDeleted == true ? 1 : 0,
    };
  }

  DeckCardPreferenceEntity toEntity() {
    return DeckCardPreferenceEntity(
      deckId: deckId,
      cardId: cardId,
      lastReviewAt: lastReviewAt,
      createdAt: createdAt,
      updatedAt: updatedAt,
      isDeleted: isDeleted,
    );
  }

  factory DeckCardPreferenceModel.fromEntity(DeckCardPreferenceEntity entity) {
    return DeckCardPreferenceModel(
      deckId: entity.deckId,
      cardId: entity.cardId,
      lastReviewAt: entity.lastReviewAt,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      isDeleted: entity.isDeleted,
    );
  }
}
