import 'package:wistiq_project/src/data/service/local/hive/hive_boxes/card_hb.dart';
import 'package:wistiq_project/src/domain/entities/card_entity.dart';

extension CardHiveMapper on CardHiveBox {
  CardEntity toDomain(int id) {
    return CardEntity(id: id, front: front, back: back, hint: hint);
  }
}

extension CardEntityToHiveMapper on CardEntity {
  CardHiveBox toHive() {
    return CardHiveBox(front: front, back: back, hint: hint);
  }
}
