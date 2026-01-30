import 'package:equatable/equatable.dart';
import 'package:wistiq_project/src/core/enum/visibility_level.dart';

class CollectionEntity extends Equatable {
  final String id;
  final String ownerId;
  final String name;
  final VisibilityLevel visibilityLevel;
  final bool isFavorite;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDeleted;

  const CollectionEntity({
    required this.id,
    required this.ownerId,
    required this.name,
    required this.visibilityLevel,
    required this.isFavorite,
    required this.createdAt,
    required this.updatedAt,
    required this.isDeleted,
  });

  CollectionEntity copyWith({
    String? id,
    String? ownerId,
    String? name,
    VisibilityLevel? visibilityLevel,
    bool? isFavorite,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isDeleted,
  }) {
    return CollectionEntity(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      name: name ?? this.name,
      visibilityLevel: visibilityLevel ?? this.visibilityLevel,
      isFavorite: isFavorite ?? this.isFavorite,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }

  @override
  List<Object?> get props => [id, ownerId, name, visibilityLevel, isFavorite, createdAt, updatedAt, isDeleted];
}
