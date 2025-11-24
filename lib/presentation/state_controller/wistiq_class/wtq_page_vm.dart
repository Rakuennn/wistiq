import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/service/wistiq_class_service.dart';
import 'package:wistiq_project/presentation/state_controller/user_notifier.dart';
import 'package:wistiq_project/presentation/state_controller/wistiq_class/model/wtq_page_state.dart';

final wtqPageViewModelProvider = AsyncNotifierProvider.family
    .autoDispose<WtqPageViewModel, WtqPageState, int>(WtqPageViewModel.new);

class WtqPageViewModel extends AsyncNotifier<WtqPageState> {
  WtqPageViewModel(this.wtqClassId);

  final int wtqClassId;

  @override
  Future<WtqPageState> build() async {
    final user = await ref.watch(userNotifierProvider.future);
    final wistiqClassService = ref.watch(wistiqClassServiceProvider);
    final wistiqClass = await wistiqClassService.fetchWistiqClassById(wtqClassId);

    final wtqEnroll = user.enrolledClasses.firstWhere(
      (enroll) => enroll.classId == wistiqClass.id,
      orElse: () => throw Exception('User enrollment not found for class ID $wtqClassId.'),
    );

    return WtqPageState(
      className: wistiqClass.className,
      authorName: user.name,
      isFavorite: wtqEnroll.isFavorite,
      wtqClassId: wistiqClass.id,
      visibilityLevel: wistiqClass.visibilityLevel,
    );
  }

  Future<void> toggleFavorite() async {
    final user = await ref.read(userNotifierProvider.future);

    await ref
        .read(userNotifierProvider.notifier)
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
