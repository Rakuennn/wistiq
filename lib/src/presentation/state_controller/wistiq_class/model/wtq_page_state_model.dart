import 'package:wistiq_project/src/core/models/enum/visibility_level.dart';

class WtqPageStateModel {
  final int wtqClassId;
  final String className;
  final String authorName;
  final bool isFavorite;
  final VisibilityLevel visibilityLevel;

  WtqPageStateModel({
    required this.wtqClassId,
    required this.className,
    required this.authorName,
    required this.isFavorite,
    required this.visibilityLevel,
  });
}
