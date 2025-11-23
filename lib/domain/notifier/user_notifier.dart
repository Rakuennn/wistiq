import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/entities/user_entity.dart';
import 'package:wistiq_project/domain/usecase/user/fetch_first_user.dart';
import 'package:wistiq_project/domain/usecase/user/remove_user_enrolled_class.dart';
import 'package:wistiq_project/domain/usecase/user/update_user.dart';
import 'package:wistiq_project/domain/usecase/user/add_user_enroll_class.dart';
import 'package:wistiq_project/domain/usecase/user/update_user_enroll_class.dart';
import 'package:wistiq_project/domain/usecase/user/update_user_streak.dart';

// Single Source of Truth
class UserNotifier extends AsyncNotifier<UserEntity> {
  @override
  FutureOr<UserEntity> build() async {
    final findFirstUser = ref.watch(fetchUserProvider);
    return await findFirstUser();
  }

  FutureOr<void> addUserEnrollmentClass({
    required int userId,
    required int newEnrolledClassesId,
  }) async {
    await ref.read(addUserEnrolledClassProvider)(
      userId: userId,
      newEnrolledClassesId: newEnrolledClassesId,
    );
    await refetchUser();
  }

  FutureOr<void> removeUserEnrollmentClass({
    required int userId,
    required int enrolledClassesId,
  }) async {
    await ref.read(removeUserEnrolledClassProvider)(
      userId: userId,
      enrolledClassesId: enrolledClassesId,
    );
    await refetchUser();
  }

  FutureOr<void> updateUserEnrollClass({
    required int userId,
    required int enrolledClassesId,
    required bool isFavorite,
    required DateTime lastReviewedAt,
  }) async {
    await ref.read(updateUserEnrollClassProvider)(
      userId: userId,
      enrolledClassesId: enrolledClassesId,
      isFavorite: isFavorite,
      lastReviewedAt: lastReviewedAt,
    );
    await refetchUser();
  }

  FutureOr<void> updateUserStreak({required int userId, required int streak}) async {
    await ref.read(updateUserStreakProvider)(userId: userId, streak: streak);
    await refetchUser();
  }

  FutureOr<void> updateUser({required int id, required String name, String? lastName}) async {
    await ref.read(updateUserProvider)(id: id, name: name, lastName: lastName);
    await refetchUser();
  }

  FutureOr<void> refetchUser() async {
    state = AsyncValue.data(await ref.read(fetchUserProvider)());
  }
}

final userNotifierProvider = AsyncNotifierProvider<UserNotifier, UserEntity>(UserNotifier.new);
