import 'package:wistiq_project/src/core/enum/card_status.dart';
import 'package:wistiq_project/src/data/service/sqflite/table/card_table.dart';
import 'package:wistiq_project/src/domain/entity/card_entity.dart';

class CardModel extends CardEntity {
  const CardModel({
    required super.id,
    required super.front,
    required super.back,
    required super.hint,
    required super.status,
    required super.isFavorite,
    required super.createdAt,
    required super.updatedAt,
    required super.isDeleted,
  });

  factory CardModel.fromMap(Map<String, dynamic> map) {
    return CardModel(
      id: map[CardTable.id] as String,
      front: map[CardTable.front] as String,
      back: map[CardTable.back] as String,
      hint: map[CardTable.hint] as String,
      status: CardStatus.values[map[CardTable.status] as int],
      isFavorite: map[CardTable.isFavorite] as int == 1,
      createdAt: DateTime.parse(map[CardTable.createdAt] as String),
      updatedAt: DateTime.parse(map[CardTable.updatedAt] as String),
      isDeleted: map[CardTable.isDeleted] as int == 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      CardTable.id: id,
      CardTable.front: front,
      CardTable.back: back,
      CardTable.hint: hint,
      CardTable.status: status.index,
      CardTable.isFavorite: isFavorite == true ? 1 : 0,
      CardTable.createdAt: createdAt.toIso8601String(),
      CardTable.updatedAt: updatedAt.toIso8601String(),
      CardTable.isDeleted: isDeleted == true ? 1 : 0,
    };
  }

  CardEntity toEntity() {
    return CardEntity(
      id: id,
      front: front,
      back: back,
      hint: hint,
      status: status,
      isFavorite: isFavorite,
      createdAt: createdAt,
      updatedAt: updatedAt,
      isDeleted: isDeleted,
    );
  }

  factory CardModel.fromEntity(CardEntity entity) {
    return CardModel(
      id: entity.id,
      front: entity.front,
      back: entity.back,
      hint: entity.hint,
      status: entity.status,
      isFavorite: entity.isFavorite,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      isDeleted: entity.isDeleted,
    );
  }
}
