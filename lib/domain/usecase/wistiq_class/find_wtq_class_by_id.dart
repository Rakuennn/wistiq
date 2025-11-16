import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/data/repositories_Impl/wistiq_class_repository.dart';
import 'package:wistiq_project/domain/entities/wistiq_class_entity.dart';
import 'package:wistiq_project/domain/repositories/wistiq_class_repository.dart';

final findWtqClassByIdProvider = Provider<FindWtqClassById>((ref) {
  final wistiqClassRepository = ref.watch(wistiqClassRepositoryProvider);
  return FindWtqClassById(wistiqClassRepository);
});

class FindWtqClassById {
  final IWistiqClassRepository _wistiqClassRepository;

  FindWtqClassById(this._wistiqClassRepository);

  Future<WistiqClassEntity?> call(int key) async {
    return await _wistiqClassRepository.fetchWistiqClass(key);
  }
}
