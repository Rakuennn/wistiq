import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:wistiq_project/database/hive_models/user.dart';
import 'package:wistiq_project/database/hive/hive_box.dart';
import 'package:wistiq_project/database/mapper/user_mapper.dart';
import 'package:wistiq_project/domain/models/user_model.dart';
import 'package:wistiq_project/domain/repositories/user_repository.dart';

class UserRepository implements IUserRepository {
  final Box<UserHiveModel> _userBox;

  UserRepository(this._userBox);

  @override
  Future<int> saveUser(UserModel user) async {
    return await _userBox.add(user.toHiveModel());
  }

  @override
  UserModel? getFirstUser() {
    if (_userBox.isEmpty) return null;
    return _userBox.getAt(0)?.toDomainModel();
  }

  @override
  Future<void> updateUser(int id, UserModel user) async {
    await _userBox.put(id, user.toHiveModel());
  }
}

// Riverpod Dependency Injection
final userRepositoryProvider = Provider<IUserRepository>((ref) {
  final box = Hive.box<UserHiveModel>(HiveBox.user);
  debugPrint('keys: ${box.keys.toList()}');
  for (final k in box.keys) {
    final u = box.get(k);
    debugPrint('[$k] ${(u)?.toJson()}');
  }
  return UserRepository(box);
});
