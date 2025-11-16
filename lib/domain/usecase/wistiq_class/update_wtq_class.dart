import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/data/repositories_Impl/wistiq_class_repository.dart';
import 'package:wistiq_project/domain/entities/wistiq_class_entity.dart';
import 'package:wistiq_project/domain/repositories/wistiq_class_repository.dart';

class UpdateWtqClass {
  final IWistiqClassRepository _wtqClassRepository;
  UpdateWtqClass(this._wtqClassRepository);

  Future<void> call(WistiqClassEntity wtqClass) async {
    await _wtqClassRepository.updateWistiqClass(wtqClass);
  }
}

final updateWtqClassProvider = Provider<UpdateWtqClass>((ref) {
  final wtqclassRepo = ref.read(wistiqClassRepositoryProvider);
  return UpdateWtqClass(wtqclassRepo);
});

