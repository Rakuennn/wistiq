import 'package:wistiq_project/core/constants/Enum/visibility_level.dart';
import 'package:wistiq_project/core/models/deck_enrollment_model.dart';

class CreateWtqClassRequest {
  final String className;
  final int ownerId;
  final List<int> tags;
  final VisibilityLevel visibility;
  final List<DeckEnrollmentModel> enrolledDecks;

  CreateWtqClassRequest({
    required this.className,
    required this.tags,
    required this.visibility,
    required this.ownerId,
    required this.enrolledDecks,
  });
}
