import 'package:wistiq_project/data/service/local/hive/hive_boxes/card_hb.dart';
import 'package:wistiq_project/domain/entities/card_entity.dart';

/// Mapper extensions for converting between CardHiveBox and CardEntity
///
/// This file contains ONLY Hive <-> Entity mappings.
/// For Entity -> ControllerModel mappings, see `presentation/mappers/`

extension CardHiveMapper on CardHiveBox {
  /// Converts a CardHiveBox to a CardEntity
  CardEntity toDomain(int id) {
    return CardEntity(id: id, font: font, back: back, hint: hint);
  }
}

extension CardEntityToHiveMapper on CardEntity {
  /// Converts a CardEntity to a CardHiveBox
  CardHiveBox toHive() {
    return CardHiveBox(font: font, back: back, hint: hint);
  }
}
