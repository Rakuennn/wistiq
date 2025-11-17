import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/entities/user_entity.dart';
import 'package:wistiq_project/domain/usecase/user/find_first_user.dart';

class UserNotifer extends AsyncNotifier<UserEntity> {
  @override
  FutureOr<UserEntity> build() async {
    state = const AsyncValue.loading();
    final findFirstUser = ref.read(findUserProvider);
    return await findFirstUser();
  }
}

final userProvider = AsyncNotifierProvider<UserNotifer, UserEntity>(UserNotifer.new);
