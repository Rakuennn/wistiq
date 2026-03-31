import 'package:equatable/equatable.dart';

class CollectionAddedDeckEntity extends Equatable{
  final String deckId;
  final String deckName;
  final String ownerId;
  final bool isAdded;
  final bool isFavorite;

  const CollectionAddedDeckEntity({
    required this.deckId,
    required this.deckName,
    required this.ownerId,
    required this.isAdded,
    required this.isFavorite,
  });

  CollectionAddedDeckEntity copyWith({
    String? deckId,
    String? deckName,
    String? ownerId,
    bool? isAdded,
    bool? isFavorite,
  }) {
    return CollectionAddedDeckEntity(
      deckId: deckId ?? this.deckId,
      deckName: deckName ?? this.deckName,
      ownerId: ownerId ?? this.ownerId,
      isAdded: isAdded ?? this.isAdded,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props => [
    deckId,
    deckName,
    ownerId,
    isAdded,
    isFavorite,
  ];
}
