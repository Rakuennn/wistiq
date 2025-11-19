import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/entities/user_entity.dart';
import 'package:wistiq_project/domain/usecase/user/fetch_first_user.dart';
import 'package:wistiq_project/domain/usecase/user/update_user.dart';
import 'package:wistiq_project/domain/usecase/user/update_user_enrolled_class.dart';
import 'package:wistiq_project/domain/usecase/user/update_user_streak.dart';

class UserNotifier extends AsyncNotifier<UserEntity> {
  @override
  FutureOr<UserEntity> build() async {
    final findFirstUser = ref.watch(fetchUserProvider);
    return await findFirstUser();
  }

  FutureOr<void> updateUserEnrollmentClass({
    required int userId,
    required List<int> enrolledClasses,
  }) async {
    await ref.read(updateUserEnrolledClassProvider)(
      userId: userId,
      enrolledClasses: enrolledClasses,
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
