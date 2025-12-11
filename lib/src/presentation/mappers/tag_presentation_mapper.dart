import 'package:wistiq_project/src/domain/entities/tag_entity.dart';
import 'package:wistiq_project/src/presentation/state_controller/tag/model/tag_controller_model.dart';

extension TagPresentationMapper on TagEntity {
  TagControllerModel toControllerModel() {
    return TagControllerModel(
      id: id,
      name: tagName,
    );
  }
}