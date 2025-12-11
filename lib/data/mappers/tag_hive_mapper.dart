import 'package:wistiq_project/data/service/local/hive/hive_boxes/tag_hb.dart';
import 'package:wistiq_project/domain/entities/tag_entity.dart';

extension TagHiveMapper on TagHiveBox {
  TagEntity toDomain() {
    return TagEntity(id: key as int, tagName: tagName);
  }
}

extension TagEntityToHiveMapper on TagEntity {
  TagHiveBox toHive() {
    return TagHiveBox(tagName: tagName);
  }
}
