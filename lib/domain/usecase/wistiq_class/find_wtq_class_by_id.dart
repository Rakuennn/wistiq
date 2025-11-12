import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/repositories_Impl/wistiq_class_repository.dart';
import 'package:wistiq_project/domain/models/wistiq_class_model.dart';
import 'package:wistiq_project/domain/repositories/wistiq_class_repository.dart';

final findWtqClassByIdProvider = Provider<FindWtqClassById>((ref) {
  final wistiqClassRepository = ref.watch(wistiqClassRepositoryProvider);
  return FindWtqClassById(wistiqClassRepository);
});

class FindWtqClassById {
  final IWistiqClassRepository _wistiqClassRepository;

  FindWtqClassById(this._wistiqClassRepository);

  Future<WistiqClassModel?> call(int key) async {
    return await _wistiqClassRepository.getWistiqClass(key);
  }
}
