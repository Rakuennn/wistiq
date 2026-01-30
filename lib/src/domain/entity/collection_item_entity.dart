import 'package:equatable/equatable.dart';

class CollectionItemEntity extends Equatable {
  final String collectionId;
  final String deckId;
  final int progress;
  final DateTime lastReviewAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDeleted;

  const CollectionItemEntity({
    required this.collectionId,
    required this.deckId,
    required this.progress,
    required this.lastReviewAt,
    required this.createdAt,
    required this.updatedAt,
    required this.isDeleted,
  });

  CollectionItemEntity copyWith({
    String? collectionId,
    String? deckId,
    int? progress,
    DateTime? lastReviewAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isDeleted,
  }) {
    return CollectionItemEntity(
      collectionId: collectionId ?? this.collectionId,
      deckId: deckId ?? this.deckId,
      progress: progress ?? this.progress,
      lastReviewAt: lastReviewAt ?? this.lastReviewAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }

  @override
  List<Object?> get props => [
    collectionId,
    deckId,
    progress,
    lastReviewAt,
    createdAt,
    updatedAt,
    isDeleted,
  ];
}
