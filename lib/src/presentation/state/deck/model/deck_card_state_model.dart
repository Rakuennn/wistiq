import 'package:wistiq_project/src/core/models/enum/card_status.dart';

class DeckCardStateModel {
  final int id;
  final String font;
  final String back;
  final String hint;
  final bool isFavorite;
  final CardStatus status;

  DeckCardStateModel({
    required this.id,
    required this.font,
    required this.back,
    required this.hint,
    required this.isFavorite,
    required this.status,
  });
}
