import 'package:wistiq_project/data/service/local/hive/hive_boxes/tag_hb.dart';
import 'package:wistiq_project/domain/entities/tag_entity.dart';

/// Mapper extensions for converting between TagHiveBox and TagEntity

extension TagHiveMapper on TagHiveBox {
  /// Converts a TagHiveBox to a TagEntity
  TagEntity toDomain() {
    return TagEntity(id: key as int, tagName: tagName);
  }
}

extension TagEntityToHiveMapper on TagEntity {
  /// Converts a TagEntity to a TagHiveBox
  TagHiveBox toHive() {
    return TagHiveBox(tagName: tagName);
  }
}
