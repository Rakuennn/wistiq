import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/data/repositories_Impl/wistiq_class_repository.dart';
import 'package:wistiq_project/domain/repositories/wistiq_class_repository.dart';

class DeleteWtqClass {
  DeleteWtqClass(this._wistiqClassRepository);

  final IWistiqClassRepository _wistiqClassRepository;

  Future<void> call({required int classId}) async {
    await _wistiqClassRepository.deleteWistiqClass(classId);
  }
}

final deleteWtqClassProvider = Provider<DeleteWtqClass>((ref) {
  return DeleteWtqClass(ref.read(wistiqClassRepositoryProvider));
});
