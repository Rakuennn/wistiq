import 'package:wistiq_project/src/core/models/enum/card_status.dart';

class DeckCardStateModel {
  final int id;
  final String front;
  final String back;
  final String hint;
  final bool isFavorite;
  final CardStatus status;

  DeckCardStateModel({
    required this.id,
    required this.front,
    required this.back,
    required this.hint,
    required this.isFavorite,
    required this.status,
  });
}
