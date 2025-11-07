import 'package:hive_ce/hive.dart';

class DeckEnrollmentHiveModel with HiveObjectMixin {
  int userId;
  int classId;
  int deckId;
  int progress;
  DateTime lastReviewed;
  bool isFavorite;

  DeckEnrollmentHiveModel({
    required this.userId,
    required this.classId,
    required this.deckId,
    required this.progress,
    required this.lastReviewed,
    required this.isFavorite,
  });
}
