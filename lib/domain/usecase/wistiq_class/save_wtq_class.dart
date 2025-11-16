import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/repositories_Impl/_repositories.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/dto/create_wtq_class_request.dart';
import 'package:wistiq_project/domain/entities/wistiq_class_entity.dart';
import 'package:wistiq_project/domain/repositories/wistiq_class_repository.dart';

final saveWtqClassProvider = Provider<SaveWtqClass>((ref) {
  final repo = ref.read(wistiqClassRepositoryProvider);
  return SaveWtqClass(repo);
});

class SaveWtqClass {
  final IWistiqClassRepository _wistiqClassRepository;
  SaveWtqClass(this._wistiqClassRepository);

  Future<int> call(CreateWtqClassRequest request) async {
    final wtqClass = WistiqClassEntity(
      id:-1,
      ownerId: request.ownerId,
      tags: request.tags,
      className: request.className,
      visibility: request.visibility,
    );
    return await _wistiqClassRepository.createWistiqClass(wtqClass);
  }
}
