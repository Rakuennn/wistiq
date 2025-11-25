import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/presentation/state_controller/user_controller.dart';
import 'package:wistiq_project/presentation/state_controller/wistiq_class/model/wtq_page_state.dart';
import 'package:wistiq_project/presentation/state_controller/wistiq_class/wtq_class_controller.dart';

final wtqPageViewModelProvider = AsyncNotifierProvider.family
    .autoDispose<WtqPageViewModel, WtqPageState, int>(WtqPageViewModel.new);

class WtqPageViewModel extends AsyncNotifier<WtqPageState> {
  WtqPageViewModel(this.wtqClassId);

  final int wtqClassId;

  @override
  Future<WtqPageState> build() async {
    final user = await ref.watch(userControllerProvider.future);
    final wistiqClassData = await ref.watch(
      wistiqClassControllerProvider(wtqClassId).selectAsync(
        (data) => (id: data.id, className: data.className, visibilityLevel: data.visibilityLevel),
      ),
    );

    final wtqEnroll = user.enrolledClasses.firstWhere(
      (enroll) => enroll.classId == wistiqClassData.id,
      orElse: () => throw Exception('User enrollment not found for class ID $wtqClassId.'),
    );

    return WtqPageState(
      className: wistiqClassData.className,
      authorName: user.name,
      isFavorite: wtqEnroll.isFavorite,
      wtqClassId: wistiqClassData.id,
      visibilityLevel: wistiqClassData.visibilityLevel,
    );
  }

  Future<void> toggleFavorite() async {
    final user = await ref.read(userControllerProvider.future);

    await ref
        .read(userControllerProvider.notifier)
        .updateUserEnrollClass(
          userId: user.id,
          enrolledClassesId: wtqClassId,
          isFavorite: !user.enrolledClasses
              .firstWhere((enroll) => enroll.classId == wtqClassId)
              .isFavorite,
          lastReviewedAt: user.enrolledClasses
              .firstWhere((enroll) => enroll.classId == wtqClassId)
              .lastReviewedAt,
        );
  }
}
