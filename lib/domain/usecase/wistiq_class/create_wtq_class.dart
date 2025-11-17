import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/data/repositories_Impl/wistiq_class_repository.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/dto/create_wtq_class_request.dart';
import 'package:wistiq_project/domain/entities/wistiq_class_entity.dart';
import 'package:wistiq_project/domain/repositories/wistiq_class_repository.dart';

final createWtqClassProvider = Provider<CreateWtqClass>((ref) {
  final repo = ref.read(wistiqClassRepositoryProvider);
  return CreateWtqClass(repo);
});

class CreateWtqClass {
  final IWistiqClassRepository _wistiqClassRepository;
  CreateWtqClass(this._wistiqClassRepository);

  Future<int> call(CreateWtqClassRequest request) async {
    final wtqClass = WistiqClassEntity(
      id: -1,
      ownerId: request.ownerId,
      tags: request.tags,
      className: request.className,
      visibilityLevel: request.visibility,
      enrolledDecks: request.enrolledDecks,
    );
    return await _wistiqClassRepository.createWistiqClass(wtqClass);
  }
}
