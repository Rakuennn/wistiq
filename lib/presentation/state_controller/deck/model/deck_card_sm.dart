class DeckCardStateModel {
  final int id;
  final String font;
  final String back;
  final String hint;
  final bool isFavorite;

  DeckCardStateModel({
    required this.id,
    required this.font,
    required this.back,
    required this.hint,
    required this.isFavorite,
  });
}
