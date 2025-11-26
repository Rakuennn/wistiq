import 'package:wistiq_project/domain/entities/card_entity.dart';
import 'package:wistiq_project/presentation/state_controller/deck/model/deck_card_sm.dart';

extension DeckCardStateMapper on CardEntity {
  DeckCardStateModel toDeckCardStateModel(bool isFavorite) {
    return DeckCardStateModel(id: id, font: font, back: back, hint: hint, isFavorite: isFavorite);
  }
}

extension DeckCardStateMapperList on List<CardEntity>{
  List<DeckCardStateModel> toDeckCardStateModel(bool isFavorite) {
    return map((card) => card.toDeckCardStateModel(isFavorite)).toList();
  }
}
