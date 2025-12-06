import 'package:wistiq_project/data/hive/hive_boxes/_hive_models.dart';
import 'package:wistiq_project/domain/entities/tag_entity.dart';

extension TagEntityMapper on TagHiveBox {
  TagEntity toDomainModel() {
    return TagEntity(id: key, tagName: tagName);
  }
}

extension TagHiveBoxMapper on TagEntity {
  TagHiveBox toHiveModel() {
    return TagHiveBox(tagName: tagName);
  }
}

extension TagListHiveModelMapper on List<TagEntity> {
  List<TagHiveBox> toHiveModel() {
    return map((tag) => tag.toHiveModel()).toList();
  }
}

extension TagListModelMapper on List<TagHiveBox> {
  List<TagEntity> toDomainModel() {
    return map((tagHive) => tagHive.toDomainModel()).toList();
  }
}
