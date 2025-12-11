import 'package:wistiq_project/src/domain/entities/wistiq_class_entity.dart';
import 'package:wistiq_project/src/presentation/state_controller/wistiq_class/model/wtq_controller_model.dart';

extension WistiqClassPresentationMapper on WistiqClassEntity {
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
