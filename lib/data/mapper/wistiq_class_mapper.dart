import 'package:wistiq_project/data/hive/hive_boxes/wistiq_class_hb.dart';
import 'package:wistiq_project/domain/entities/wistiq_class_entity.dart';

extension WistiqClassEntityMapper on WistiqClassHiveBox {
  WistiqClassEntity toDomainModel() {
    return WistiqClassEntity(
      id: key,
      ownerId: ownerId,
      tags: tags.toList(),
      className: className,
      visibilityLevel: visibilityLevel,
      enrolledDecks: enrolledDecks,
    );
  }
}

extension WistiqClassHiveBoxMapper on WistiqClassEntity {
  WistiqClassHiveBox toHiveModel() {
    return WistiqClassHiveBox(
      ownerId: ownerId,
      tags: tags.toList(),
      className: className,
      visibilityLevel: visibilityLevel,
      enrolledDecks: enrolledDecks,
    );
  }
}
