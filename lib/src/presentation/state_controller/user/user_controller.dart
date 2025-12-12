import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/logging/app_logger.dart';
import 'package:wistiq_project/src/data/repositories/user/user_repository_hive.dart';
import 'package:wistiq_project/src/domain/use_cases/user/create_guest_user_usecase.dart';
import 'package:wistiq_project/src/presentation/mappers/user_presentation_mapper.dart';
import 'package:wistiq_project/src/presentation/state_controller/user/model/user_controller_model.dart';

class UserController extends AsyncNotifier<UserControllerModel> {
  @override
  FutureOr<UserControllerModel> build() async {
    AppLogger.methodCall('UserController', 'build');

    final result = await ref.read(createGuestUserUsecaseProvider)();
    return result.when(
      success: (user) => user.toControllerModel(),
      failure: (error) => throw error,
    );
  }

  FutureOr<void> toggleFavoriteEnrolledClass({required int wtqClassId}) async {
    AppLogger.methodCall(
      'UserController',
      'toggleFavoriteEnrolledClass',
      params: {'wtqClassId': wtqClassId},
    );

    final userModel = state.value;
    if (userModel == null) return;

    final user = await ref.read(userRepositoryProvider).fetchUserById(userModel.id);
    if (user == null) return;

    final updatedClasses = user.enrolledClasses.map((c) {
      if (c.wtqClassId == wtqClassId) {
        return c.copyWith(isFavorite: !c.isFavorite);
      }
      return c;
    }).toList();

    await ref
        .read(userRepositoryProvider)
        .updateUser(user.copyWith(enrolledClasses: updatedClasses));

    ref.invalidateSelf();
  }
}

final userControllerProvider = AsyncNotifierProvider<UserController, UserControllerModel>(
  UserController.new,
);
