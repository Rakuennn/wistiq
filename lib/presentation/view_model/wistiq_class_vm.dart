import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/dto/create_wtq_class_request.dart';
import 'package:wistiq_project/domain/models/wistiq_class_model.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/find_wtq_class_by_id.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/save_wtq_class.dart';

class WistiqClassVM extends StateNotifier<AsyncValue<WistiqClassModel>> {
  final FindWtqClassById _findWtqClassById;
  final SaveWtqClass _saveWtqClass;

  WistiqClassVM(this._findWtqClassById, this._saveWtqClass) : super(const AsyncValue.loading());

  Future<void> loadWistiqClass(int id) async {
    state = const AsyncValue.loading();
    
    try {
      final wistiqClass = await _findWtqClassById(id);
      state = AsyncValue.data(wistiqClass!);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return;
    }
  }

  Future<int> saveWistiqClass(CreateWtqClassRequest request) async {
    final previous = state;
    state = const AsyncValue.loading();

    //Todo: handle error case
    try {
      final int newClassId = await _saveWtqClass(request);
       final wistiqClass = await _findWtqClassById(newClassId);
      state = AsyncValue.data(wistiqClass!);
      return newClassId;
    } catch (e, st) {
      state = previous;
      state = AsyncValue.error(e, st);
    }
    return -1;
  }
}

final wistiqClassVMProvider = StateNotifierProvider<WistiqClassVM, AsyncValue<WistiqClassModel>>((ref) {
  final findUsecase = ref.watch(findWtqClassByIdProvider);
  final saveUsecase = ref.watch(saveWtqClassProvider);
  return WistiqClassVM(findUsecase, saveUsecase);
});
