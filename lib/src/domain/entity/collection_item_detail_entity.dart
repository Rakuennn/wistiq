import 'package:equatable/equatable.dart';

class CollectionItemDetailEntity extends Equatable {
  final String deckId;
  final String deckName;
  final bool isFavorite;
  final int totalCardCount;
  final int progress;

  const CollectionItemDetailEntity({
    required this.deckId,
    required this.deckName,
    required this.isFavorite,
    required this.totalCardCount,
    required this.progress,
  });

  @override
  List<Object?> get props => [
    deckId,
    deckName,
    isFavorite,
    totalCardCount,
    progress,
  ];
}
