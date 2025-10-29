import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/entities/wistiq_class/wistiq_class.dart';
import 'package:wistiq_project/database/repositories/wistiq_class_repository.dart';

final findWtqClassByIdProvider = Provider<FindWtqClassById>((ref) {
  final wistiqClassRepository = ref.watch(wistiqClassProvider);
  return FindWtqClassById(wistiqClassRepository);
});

class FindWtqClassById {
  final WistiqClassRepository wistiqClassRepository;

  FindWtqClassById(this.wistiqClassRepository);

  WistiqClass? call(int id) {
    return wistiqClassRepository.getWistiqClass(id);
  }
}
