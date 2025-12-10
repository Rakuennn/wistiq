import 'package:wistiq_project/domain/entities/tag_entity.dart';
import 'package:wistiq_project/presentation/state_controller/tag/model/tag_controller_model.dart';

extension TagPresentationMapper on TagEntity {
  TagControllerModel toControllerModel() {
    return TagControllerModel(
      id: id,
      name: tagName,
    );
  }
}