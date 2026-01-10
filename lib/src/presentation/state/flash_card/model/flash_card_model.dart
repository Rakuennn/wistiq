class FlashCardModel {
  final int cardId;
  final int deckId;
  final bool isFavorite;
  final String front;
  final String back;
  final String hint;

  FlashCardModel({
    required this.cardId,
    required this.deckId,
    required this.isFavorite,
    required this.front,
    required this.back,
    required this.hint,
  });
}
