import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/entities/user_entity.dart';
import 'package:wistiq_project/domain/service/user_service.dart';

// Single Source of Truth
class UserController extends AsyncNotifier<UserEntity> {
  @override
  FutureOr<UserEntity> build() async {
    final userService = ref.watch(userServiceProvider);
    return await userService.fetchFirstUser();
  }

  FutureOr<void> addUserEnrollmentClass({
    required int userId,
    required int newEnrolledClassesId,
  }) async {
    await ref
        .read(userServiceProvider)
        .addUserEnrolledClass(userId: userId, newEnrolledClassesId: newEnrolledClassesId);
    await refetchUser();
  }

  FutureOr<void> removeUserEnrollmentClass({
    required int userId,
    required int enrolledClassesId,
  }) async {
    await ref
        .read(userServiceProvider)
        .removeUserEnrolledClass(userId: userId, enrolledClassesId: enrolledClassesId);
    await refetchUser();
  }

  FutureOr<void> updateUserEnrollClass({
    required int userId,
    required int enrolledClassesId,
    required bool isFavorite,
    required DateTime lastReviewedAt,
  }) async {
    await ref
        .read(userServiceProvider)
        .updateUserEnrollClass(
          userId: userId,
          enrolledClassesId: enrolledClassesId,
          isFavorite: isFavorite,
          lastReviewedAt: lastReviewedAt,
        );
    await refetchUser();
  }

  FutureOr<void> updateUserStreak({required int userId, required int streak}) async {
    await ref.read(userServiceProvider).updateUserStreak(userId: userId, streak: streak);
    await refetchUser();
  }

  FutureOr<void> updateUser({required int id, required String name, String? lastName}) async {
    await ref.read(userServiceProvider).updateUser(id: id, name: name, lastName: lastName);
    await refetchUser();
  }

  FutureOr<void> refetchUser() async {
    state = AsyncValue.data(await ref.read(userServiceProvider).fetchFirstUser());
  }
}

final userControllerProvider = AsyncNotifierProvider<UserController, UserEntity>(
  UserController.new,
);
