import 'package:wistiq_project/database/hive_models/_hive_models.dart';
import 'package:wistiq_project/domain/models/tag_model.dart';

extension TagModelMapper on TagHiveModel {
  TagModel toDomainModel() {
    return TagModel(id: key, tagName: tagName);
  }
}

extension TagHiveModelMapper on TagModel {
  TagHiveModel toHiveModel() {
    return TagHiveModel(tagName: tagName);
  }
}

extension TagListHiveModelMapper on List<TagModel> {
  List<TagHiveModel> toHiveModel() {
    return map((tag) => tag.toHiveModel()).toList();
  }
}

extension TagListModelMapper on List<TagHiveModel> {
  List<TagModel> toDomainModel() {
    return map((tagHive) => tagHive.toDomainModel()).toList();
  }
}
