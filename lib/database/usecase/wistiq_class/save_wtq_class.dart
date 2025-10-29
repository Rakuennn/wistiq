import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/entities/wistiq_class/wistiq_class.dart';
import 'package:wistiq_project/database/repositories/_repositories.dart';

final saveWtqClassProvider = Provider<SaveWtqClass>((ref) {
  final repo = ref.read(wistiqClassProvider);
  return SaveWtqClass(repo);
});

class SaveWtqClass {
  final WistiqClassRepository wistiqClassRepository;
  SaveWtqClass(this.wistiqClassRepository);

  Future<void> call(WistiqClass wtqClass) async {
    await wistiqClassRepository.saveWistiqClass(wtqClass);
  }
}
