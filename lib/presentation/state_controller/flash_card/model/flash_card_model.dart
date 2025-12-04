class FlashCardModel {
  final int cardId;
  final int deckId;
  final bool isFavorite;
  final String font;
  final String back;
  final String hint;

  FlashCardModel({
    required this.cardId,
    required this.deckId,
    required this.isFavorite,
    required this.font,
    required this.back,
    required this.hint,
  });
}
