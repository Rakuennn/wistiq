class CardControllerModel {
  final int id;
  final int deckId;
  final String font;
  final String back;
  final String hint;
  final bool isFavorite;

  CardControllerModel({
    required this.id,
    required this.font,
    required this.back,
    required this.hint,
    required this.isFavorite,
    required this.deckId,
  });

  //Todo Hash code here
}
