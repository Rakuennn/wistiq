import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/data/repositories_Impl/wistiq_class_repository.dart';
import 'package:wistiq_project/domain/entities/wistiq_class_entity.dart';
import 'package:wistiq_project/domain/repositories/wistiq_class_repository.dart';

final fetchWtqClassByIdProvider = Provider<FetchWtqClassById>((ref) {
  final wistiqClassRepository = ref.watch(wistiqClassRepositoryProvider);
  return FetchWtqClassById(wistiqClassRepository);
});

class FetchWtqClassById {
  final IWistiqClassRepository _wistiqClassRepository;

  FetchWtqClassById(this._wistiqClassRepository);

  Future<WistiqClassEntity> call(int id) async {
    final result = await _wistiqClassRepository.fetchWistiqClassById(id);
    if (result == null) {
      throw Exception('Class not found');
    }
    return result;
  }
}
