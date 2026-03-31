import 'package:equatable/equatable.dart';

class CollectionItemState extends Equatable {
  final String deckId;
  final String deckName;
  final bool isFavorite;
  final int totalCardCount;
  final int progress;
  final int percentage;

  const CollectionItemState({
    required this.deckId,
    required this.deckName,
    required this.isFavorite,
    required this.totalCardCount,
    required this.progress,
    required this.percentage,
  });

  CollectionItemState copyWith({
    String? deckId,
    String? deckName,
    bool? isFavorite,
    int? totalCardCount,
    int? progress,
    int? percentage,
  }) {
    return CollectionItemState(
      deckId: deckId ?? this.deckId,
      deckName: deckName ?? this.deckName,
      isFavorite: isFavorite ?? this.isFavorite,
      totalCardCount: totalCardCount ?? this.totalCardCount,
      progress: progress ?? this.progress,
      percentage: percentage ?? this.percentage,
    );
  }

  @override
  List<Object?> get props => [
    deckId,
    deckName,
    isFavorite,
    totalCardCount,
    progress,
    percentage,
  ];
}
