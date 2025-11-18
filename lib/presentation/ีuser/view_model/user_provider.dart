import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/entities/user_entity.dart';
import 'package:wistiq_project/domain/usecase/user/find_first_user.dart';
import 'package:wistiq_project/domain/usecase/user/update_user_enrolled_class.dart';

class UserNotifer extends AsyncNotifier<UserEntity> {
  @override
  FutureOr<UserEntity> build() async {
    final findFirstUser = ref.read(findUserProvider);
    return await findFirstUser();
  }

  FutureOr<void> updateUserEnrollmentClass({required int userId, required List<int> enrolledClasses}) async{
    final updateUserEnrolledClass = ref.read(updateUserEnrolledClassProvider);
    await updateUserEnrolledClass(userId: userId, enrolledClasses: enrolledClasses);
    ref.invalidateSelf();
  }
}

final userProvider = AsyncNotifierProvider<UserNotifer, UserEntity>(UserNotifer.new);
