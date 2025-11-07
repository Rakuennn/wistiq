import 'package:hive_ce/hive.dart';

class ClassEnrollmentHiveModel with HiveObjectMixin {
  int userId;
  int classId;
  DateTime lastReviewedAt;
  bool isFavorite;

  ClassEnrollmentHiveModel({
    required this.userId,
    required this.classId,
    required this.lastReviewedAt,
    required this.isFavorite,
  });
}
