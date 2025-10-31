import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/entities/user/user.dart';
import 'package:wistiq_project/domain/usecase/user/find_first_user.dart';

class UserViewModel extends StateNotifier<AsyncValue<User>> {
  final FindFirstUser _findFirstUser;
  UserViewModel(this._findFirstUser) : super(const AsyncValue.loading()){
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

final userViewModelProvider = StateNotifierProvider<UserViewModel, AsyncValue<User>>((ref) {
  final usecase = ref.read(findUserProvider);
  return UserViewModel(usecase);
});