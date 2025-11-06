import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/entities/wistiq_class/wistiq_class.dart';
import 'package:wistiq_project/database/repositories_Impl/wistiq_class_repository.dart';
import 'package:wistiq_project/domain/repositories/wistiq_class_repository.dart';

final findWtqClassByIdProvider = Provider<FindWtqClassById>((ref) {
  final wistiqClassRepository = ref.watch(wistiqClassProvider);
  return FindWtqClassById(wistiqClassRepository);
});

class FindWtqClassById {
  final IWistiqClassRepository _wistiqClassRepository;

  FindWtqClassById(this._wistiqClassRepository);

  WistiqClass? call(int key) {
    return _wistiqClassRepository.getWistiqClass(key);
  }
}
