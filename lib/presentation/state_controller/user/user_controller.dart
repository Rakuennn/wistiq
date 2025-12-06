import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/mapper/user_mapper.dart';
import 'package:wistiq_project/domain/service/user_service.dart';
import 'package:wistiq_project/presentation/state_controller/user/model/user_controller_model.dart';

class UserController extends AsyncNotifier<UserControllerModel> {
  @override
  FutureOr<UserControllerModel> build() async {
    final userService = ref.watch(userServiceProvider);
    final result = await userService.fetchFirstUser();
    return result.toUserControllerModel();
  }

  FutureOr<void> toggleFavoriteEnrolledClass({required int wtqClassId}) async {
    final user = state.value;
    if (user == null) return;

    await ref
        .read(userServiceProvider)
        .toggleFavoriteEnrolledClass(userId: user.id, wtqClassId: wtqClassId);
    ref.invalidateSelf();
  }
}

final userControllerProvider = AsyncNotifierProvider<UserController, UserControllerModel>(
  UserController.new,
);
