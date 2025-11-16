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
}
