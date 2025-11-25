class DeckEnrollmentModel {
  int deckId;
  int progress;
  DateTime lastReviewedAt;
  bool isFavorite;

  DeckEnrollmentModel({
    required this.deckId,
    required this.progress,
    required this.lastReviewedAt,
    required this.isFavorite,
  });

  DeckEnrollmentModel copyWith({
    int? deckId,
    int? progress,
    DateTime? lastReviewedAt,
    bool? isFavorite,
  }) {
    return DeckEnrollmentModel(
      deckId: deckId ?? this.deckId,
      progress: progress ?? this.progress,
      lastReviewedAt: lastReviewedAt ?? this.lastReviewedAt,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
