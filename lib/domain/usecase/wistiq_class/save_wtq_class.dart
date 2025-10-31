import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/entities/wistiq_class/wistiq_class.dart';
import 'package:wistiq_project/database/repositories_Impl/_repositories.dart';
import 'package:wistiq_project/domain/repositories/wistiq_class_repository.dart';

final saveWtqClassProvider = Provider<SaveWtqClass>((ref) {
  final repo = ref.read(wistiqClassProvider);
  return SaveWtqClass(repo);
});

class SaveWtqClass {
  final IWistiqClassRepository _wistiqClassRepository;
  SaveWtqClass(this._wistiqClassRepository);

  Future<void> call(WistiqClass wtqClass) async {
    await _wistiqClassRepository.saveWistiqClass(wtqClass);
  }
}
