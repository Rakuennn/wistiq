import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/entities/wistiq_class/wistiq_class.dart';
import 'package:wistiq_project/domain/dto/create_wtq_class_request.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/find_wtq_class_by_id.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/save_wtq_class.dart';

class WistiqClassViewModel extends StateNotifier<AsyncValue<WistiqClass>> {
  final FindWtqClassById _findWtqClassById;
  final SaveWtqClass _saveWtqClass;

  WistiqClassViewModel(this._findWtqClassById, this._saveWtqClass)
    : super(const AsyncValue.loading());

  void loadWistiqClass(int id) {
    state = const AsyncValue.loading();
    try {
      final wtsClass = _findWtqClassById(id);
      if (wtsClass == null) {
        state = AsyncValue.error(
          StateError('WistiqClass not found'),
          StackTrace.empty,
        );
        return;
      }
      state = AsyncValue.data(wtsClass);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<int> saveWistiqClass(CreateWtqClassRequest request) async {
    final previous = state;
    state = const AsyncValue.loading();

    try {
      final newClass = await _saveWtqClass(request);
      state = AsyncValue.data(newClass);
      return newClass.id!;
    } catch (e, st) {
      state = previous;
      state = AsyncValue.error(e, st);
    }
    return -1;
  }
}

final wistiqClassViewModelProvider = StateNotifierProvider<WistiqClassViewModel,AsyncValue<WistiqClass>>((ref) {
  final findUsecase = ref.watch(findWtqClassByIdProvider);
  final saveUsecase = ref.read(saveWtqClassProvider);
  return WistiqClassViewModel(findUsecase, saveUsecase);
});
