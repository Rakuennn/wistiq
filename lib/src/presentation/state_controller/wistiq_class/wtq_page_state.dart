import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/presentation/state_controller/user/user_controller.dart';
import 'package:wistiq_project/src/presentation/state_controller/wistiq_class/model/wtq_page_state_model.dart';
import 'package:wistiq_project/src/presentation/state_controller/wistiq_class/wtq_class_controller.dart';

class WtqPageState extends AsyncNotifier<WtqPageStateModel> {
  WtqPageState(this.wtqClassId);

  final int wtqClassId;

  @override
  Future<WtqPageStateModel> build() async {
    final userData = await ref.watch(
      userControllerProvider.selectAsync(
        (data) => (name: data.name, lastName: data.lastName, enrolledClasses: data.enrolledClasses),
      ),
    );

    final wistiqClassData = await ref.watch(
      wistiqClassControllerProvider(wtqClassId).selectAsync(
        (data) => (id: data.id, className: data.className, visibilityLevel: data.visibilityLevel),
      ),
    );

    final wtqEnroll = userData.enrolledClasses.firstWhere(
      (enroll) => enroll.wtqClassId == wistiqClassData.id,
      orElse: () => throw Exception('User enrollment not found for class ID $wtqClassId.'),
    );

    return WtqPageStateModel(
      className: wistiqClassData.className,
      authorName: userData.name,
      isFavorite: wtqEnroll.isFavorite,
      wtqClassId: wistiqClassData.id,
      visibilityLevel: wistiqClassData.visibilityLevel,
    );
  }

  Future<void> toggleFavorite() async {
    await ref
        .read(userControllerProvider.notifier)
        .toggleFavoriteEnrolledClass(wtqClassId: wtqClassId);
  }
}

final wtqPageStateProvider = AsyncNotifierProvider.family
    .autoDispose<WtqPageState, WtqPageStateModel, int>(WtqPageState.new);
