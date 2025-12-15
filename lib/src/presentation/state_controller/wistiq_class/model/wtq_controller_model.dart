import 'package:wistiq_project/src/core/models/enum/visibility_level.dart';
import 'package:wistiq_project/src/core/models/deck_enrollment_model.dart';

class WistiqClassControllerModel {
  final int id;
  final int ownerId;
  final String className;
  final List<DeckEnrollmentModel> enrolledDecks;
  final List<int> tags;
  final VisibilityLevel visibilityLevel;

  const WistiqClassControllerModel({
    required this.id,
    required this.ownerId,
    required this.className,
    required this.enrolledDecks,
    required this.tags,
    required this.visibilityLevel,
  });

  WistiqClassControllerModel copyWith({
    int? id,
    int? ownerId,
    String? className,
    List<DeckEnrollmentModel>? enrolledDecks,
    List<int>? tags,
    VisibilityLevel? visibilityLevel,
  }) {
    return WistiqClassControllerModel(
      id: id ?? this.id,
      ownerId: ownerId ?? this.ownerId,
      className: className ?? this.className,
      enrolledDecks: enrolledDecks ?? this.enrolledDecks,
      tags: tags ?? this.tags,
      visibilityLevel: visibilityLevel ?? this.visibilityLevel,
    );
  }
}
