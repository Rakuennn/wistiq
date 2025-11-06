import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/hive_models/wistiq_class/wistiq_class.dart';
import 'package:wistiq_project/domain/dto/create_wtq_class_request.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/find_wtq_class_by_id.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/save_wtq_class.dart';

class WistiqClassVM extends StateNotifier<AsyncValue<WistiqClass>> {
  final FindWtqClassById _findWtqClassById;
  final SaveWtqClass _saveWtqClass;

  WistiqClassVM(this._findWtqClassById, this._saveWtqClass)
    : super(const AsyncValue.loading());

  WistiqClass? loadWistiqClass(int key) {
    final wtsClass = _findWtqClassById(key);
    if (wtsClass == null) {
      return null;
    }
    return wtsClass;
  }

  Future<int> saveWistiqClass(CreateWtqClassRequest request) async {
    final previous = state;
    state = const AsyncValue.loading();

    try {
      final newClass = await _saveWtqClass(request);
      state = AsyncValue.data(newClass);
      return newClass.key;
    } catch (e, st) {
      state = previous;
      state = AsyncValue.error(e, st);
    }
    return -1;
  }
}

final wistiqClassVMProvider =
    StateNotifierProvider<WistiqClassVM, AsyncValue<WistiqClass>>((ref) {
      final findUsecase = ref.watch(findWtqClassByIdProvider);
      final saveUsecase = ref.watch(saveWtqClassProvider);
      return WistiqClassVM(findUsecase, saveUsecase);
    });
