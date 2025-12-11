import 'package:wistiq_project/src/data/service/local/hive/hive_boxes/wistiq_class_hb.dart';
import 'package:wistiq_project/src/domain/entities/wistiq_class_entity.dart';

extension WistiqClassHiveMapper on WistiqClassHiveBox {
  WistiqClassEntity toDomain() {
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

extension WistiqClassEntityToHiveMapper on WistiqClassEntity {
  WistiqClassHiveBox toHive() {
    return WistiqClassHiveBox(
      ownerId: ownerId,
      tags: tags.toList(),
      className: className,
      visibilityLevel: visibilityLevel,
      enrolledDecks: enrolledDecks,
    );
  }
}
