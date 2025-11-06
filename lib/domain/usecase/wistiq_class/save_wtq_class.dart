import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/repositories_Impl/_repositories.dart';
import 'package:wistiq_project/domain/dto/create_wtq_class_request.dart';
import 'package:wistiq_project/domain/models/wistiq_class_model.dart';
import 'package:wistiq_project/domain/repositories/wistiq_class_repository.dart';

final saveWtqClassProvider = Provider<SaveWtqClass>((ref) {
  final repo = ref.read(wistiqClassProvider);
  return SaveWtqClass(repo);
});

class SaveWtqClass {
  final IWistiqClassRepository _wistiqClassRepository;
  SaveWtqClass(this._wistiqClassRepository);

  Future<WistiqClassModel> call(CreateWtqClassRequest request) async {
    final wtqClass = WistiqClassModel(
      ownerId: request.ownerId,
      tags: request.tags,
      className: request.className,
      visibility: request.visibility,
    );
    await _wistiqClassRepository.saveWistiqClass(wtqClass);
    return wtqClass;
  }
}
