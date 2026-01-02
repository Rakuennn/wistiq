import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/data/repositories/user/user_repository_hive.dart';
import 'package:wistiq_project/src/domain/usecases/user/create_guest_user_usecase.dart';
import 'package:wistiq_project/src/presentation/state/user/model/user_controller_model.dart';

class UserController extends AsyncNotifier<UserControllerModel> {
  @override
  FutureOr<UserControllerModel> build() async {
    final result = await ref.read(createGuestUserUsecaseProvider)();
    return result.when(
      success: (user) => UserControllerModel(
        id: user.id,
        name: user.name,
        lastName: user.lastName,
        streak: user.streak,
        enrolledClasses: user.enrolledClasses,
      ),
      failure: (error) => throw error,
    );
  }

  Future<void> toggleFavoriteEnrolledClass({required int wtqClassId}) async {
    final userModel = state.value;
    if (userModel == null) return;

    final userResult = await ref.read(userRepositoryProvider).fetchUserById(userModel.id);

    final user = userResult.when(
      success: (user) {
        if (user == null) throw Exception('User not found');
        return user;
      },
      failure: (error) => throw error,
    );

    final updatedClasses = user.enrolledClasses.map((c) {
      if (c.wtqClassId == wtqClassId) {
        return c.copyWith(isFavorite: !c.isFavorite);
      }
      return c;
    }).toList();

    final updateResult = await ref
        .read(userRepositoryProvider)
        .updateUser(user.copyWith(enrolledClasses: updatedClasses));

    updateResult.when(success: (_) => ref.invalidateSelf(), failure: (error) => throw error);
  }
}

final userControllerProvider = AsyncNotifierProvider<UserController, UserControllerModel>(
  UserController.new,
);
