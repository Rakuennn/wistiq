import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/data/repositories_Impl/wistiq_class_repository.dart';
import 'package:wistiq_project/domain/entities/wistiq_class_entity.dart';
import 'package:wistiq_project/domain/repositories/wistiq_class_repository.dart';

class FetchWtqClasses {
  final IWistiqClassRepository _wistiqClassRepository;

  FetchWtqClasses(this._wistiqClassRepository);

  Future<List<WistiqClassEntity>> call() async {
    return await _wistiqClassRepository.fetchWistiqClasses();
  }
}

final fetchWtqClassesProvider = Provider<FetchWtqClasses>((ref) {
  final wistiqClassRepository = ref.watch(wistiqClassRepositoryProvider);
  return FetchWtqClasses(wistiqClassRepository);
});


