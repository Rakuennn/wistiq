import 'package:wistiq_project/data/hive/hive_boxes/wistiq_class_hb.dart';
import 'package:wistiq_project/domain/entities/wistiq_class_entity.dart';
import 'package:wistiq_project/presentation/state_controller/wistiq_class/model/wtq_controller_model.dart';

extension WistiqClassHiveBoxMapper on WistiqClassHiveBox {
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

extension WistiqClassEntityMapper on WistiqClassEntity {
  WistiqClassHiveBox toHiveModel() {
    return WistiqClassHiveBox(
      ownerId: ownerId,
      tags: tags.toList(),
      className: className,
      visibilityLevel: visibilityLevel,
      enrolledDecks: enrolledDecks,
    );
  }

  WistiqClassControllerModel toControllerModel() {
    return WistiqClassControllerModel(
      id: id,
      ownerId: ownerId,
      tags: tags,
      className: className,
      visibilityLevel: visibilityLevel,
      enrolledDecks: enrolledDecks,
    );
  }
}
