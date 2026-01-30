import 'package:equatable/equatable.dart';
import 'package:wistiq_project/src/core/enum/visibility_level.dart';

class DeckEntity extends Equatable {
  final String id;
  final String ownerId;
  final String deckName;
  final bool isFavorite;
  final VisibilityLevel visibilityLevel;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDeleted;

  const DeckEntity({
    required this.id,
    required this.ownerId,
    required this.deckName,
    required this.isFavorite,
    required this.visibilityLevel,
    required this.createdAt,
    required this.updatedAt,
    required this.isDeleted,
  });

  DeckEntity copyWith({
    String? id,
    String? ownerId,
    String? deckName,
    bool? isFavorite,
    VisibilityLevel? visibilityLevel,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isDeleted,
  }) {
    return DeckEntity(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      deckName: deckName ?? this.deckName,
      isFavorite: isFavorite ?? this.isFavorite,
      visibilityLevel: visibilityLevel ?? this.visibilityLevel,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }

  @override
  List<Object?> get props => [id, ownerId, deckName, isFavorite, visibilityLevel, createdAt, updatedAt, isDeleted];
}
