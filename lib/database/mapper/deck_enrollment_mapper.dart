import 'package:wistiq_project/database/hive_models/_hive_models.dart';
import 'package:wistiq_project/database/mapper/tag_mapper.dart';
import 'package:wistiq_project/domain/models/wistiq_class_model.dart';

extension DeckEnrollmentMapper on WistiqClassModel {
  WistiqClassHiveModel toHiveModel() {
    return WistiqClassHiveModel(
      ownerId: ownerId,
      tags: tags?.toHiveModel(),
      className: className,
      visibility: visibility,
    );
  }
}