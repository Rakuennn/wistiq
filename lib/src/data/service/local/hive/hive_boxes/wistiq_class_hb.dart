import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/src/core/models/enum/visibility_level.dart';
import 'package:wistiq_project/src/core/models/deck_enrollment_model.dart';

class WistiqClassHiveBox with HiveObjectMixin {
  final int ownerId;
  final String className;
  final List<DeckEnrollmentModel> enrolledDecks;
  final List<int> tags;
  final VisibilityLevel visibilityLevel;

  WistiqClassHiveBox({
    required this.ownerId,
    required this.className,
    required this.enrolledDecks,
    required this.tags,
    required this.visibilityLevel,
  });
}
