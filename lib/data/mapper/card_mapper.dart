import 'package:wistiq_project/data/hive/hive_boxes/_hive_models.dart';
import 'package:wistiq_project/domain/entities/card_entity.dart';

extension CardMapper on CardEntity {
  CardHiveBox toHiveModel() {
    return CardHiveBox(font: font, back: back, hint: hint);
  }
}

extension HiveCardMapper on CardHiveBox {
  CardEntity toEntityModel() {
    return CardEntity(id: key as int, font: font, back: back, hint: hint);
  }
}
