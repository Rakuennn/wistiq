import 'package:hive_ce_flutter/adapters.dart';
import 'package:wistiq_project/database/entities/user/user.dart';
import 'package:wistiq_project/database/hive/hive_box.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/repositories/user_repository.dart';

final userRepositoryProvider = Provider<IUserRepository>((ref) {
  final box = Hive.box<User>(HiveBox.user);
  return UserRepository(box);
});

final findUserByIdProvider = Provider.family<User?, String>((ref, id) {
  final repo = ref.watch(userRepositoryProvider);
  return repo.getUser(id);
});