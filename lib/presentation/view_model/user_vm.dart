import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/models/user_model.dart';
import 'package:wistiq_project/domain/usecase/user/find_first_user.dart';

class UserVM extends StateNotifier<AsyncValue<UserModel>> {
  final FindFirstUser _findFirstUser;
  UserVM(this._findFirstUser) : super(const AsyncValue.loading()) {
    _bootstrap();
  }

  Future<void> _bootstrap() => loadUser();

  Future<void> loadUser() async {
    state = const AsyncValue.loading();
    try {
      final user = await _findFirstUser();
      state = AsyncValue.data(user);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

final userVMProvider = StateNotifierProvider<UserVM, AsyncValue<UserModel>>((ref) {
  final usecase = ref.read(findUserProvider);
  return UserVM(usecase);
});
