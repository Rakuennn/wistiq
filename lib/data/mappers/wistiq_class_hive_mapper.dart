import 'package:wistiq_project/data/service/local/hive/hive_boxes/wistiq_class_hb.dart';
import 'package:wistiq_project/domain/entities/wistiq_class_entity.dart';

/// Mapper extensions for converting between WistiqClassHiveBox and WistiqClassEntity
///
/// This file contains ONLY Hive <-> Entity mappings.
/// For Entity -> ControllerModel mappings, see `presentation/mappers/`

extension WistiqClassHiveMapper on WistiqClassHiveBox {
  /// Converts a WistiqClassHiveBox to a WistiqClassEntity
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
  /// Converts a WistiqClassEntity to a WistiqClassHiveBox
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
