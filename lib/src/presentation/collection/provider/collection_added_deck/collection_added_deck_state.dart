class CollectionAddedDeckState {
  final String deckId;
  final String deckName;
  final String ownerName;
  final int totalCardCount;
  final bool isAdded;
  final bool isFavorite;

  CollectionAddedDeckState({
    required this.deckId,
    required this.deckName,
    required this.ownerName,
    required this.isAdded,
    required this.isFavorite, required this.totalCardCount,
  });

  CollectionAddedDeckState copyWith({
    String? deckId,
    String? deckName,
    String? ownerName,
    bool? isAdded,
    bool? isFavorite,
    int? totalCardCount,
  }) {
    return CollectionAddedDeckState(
      deckId: deckId ?? this.deckId,
      deckName: deckName ?? this.deckName,
      ownerName: ownerName ?? this.ownerName,
      isAdded: isAdded ?? this.isAdded,
      isFavorite: isFavorite ?? this.isFavorite,
      totalCardCount: totalCardCount ?? this.totalCardCount,
    );
  }
}
