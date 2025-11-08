import 'package:wistiq_project/database/hive_models/wistiq_class.dart';
import 'package:wistiq_project/domain/models/wistiq_class_model.dart';
import 'package:wistiq_project/database/mapper/tag_mapper.dart';

extension WistiqClassModelMapper on WistiqClassHiveModel {
  WistiqClassModel toDomainModel() {
    return WistiqClassModel(
      id: key,
      ownerId: ownerId,
      tags: tags?.toDomainModel(),
      className: className,
      visibility: visibility,
    );
  }
}

extension WistiqClassHiveModelMapper on WistiqClassModel {
  WistiqClassHiveModel toHiveModel() {
    return WistiqClassHiveModel(
      ownerId: ownerId,
      tags: tags?.toHiveModel(),
      className: className,
      visibility: visibility,
    );
  }
}
