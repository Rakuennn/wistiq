import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/database/entities/class_enrollment/class_enrollment.dart';
import 'package:wistiq_project/domain/usecase/class_enrollment/find_class_enrollment_by_user_id.dart';
import 'package:wistiq_project/domain/usecase/class_enrollment/save_class_enrollment.dart';

class ClassEnrollmentViewModel
    extends StateNotifier<AsyncValue<List<ClassEnrollment>>> {
  final FindClassEnrollmentByUserId _findClassEnrollmentByUserId;
  final SaveClassEnrollment _saveClassEnrollment;

  ClassEnrollmentViewModel(
    this._findClassEnrollmentByUserId,
    this._saveClassEnrollment,
  ) : super(const AsyncValue.loading());

  Future<void> loadClassEnrollment(int userId) async {
    state = const AsyncValue.loading();
    try {
      final classEnrollmentList = await _findClassEnrollmentByUserId(userId);
      state = AsyncValue.data(classEnrollmentList);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> addOrUpdateEnrollment(ClassEnrollment enrollment) async {
    //Optimistic update
    final prev = state;
    final current = state.value ?? const <ClassEnrollment>[];

    final next = _upsert(current, enrollment);
    state = AsyncValue.data(next);

    try {
      await _saveClassEnrollment(enrollment); 
    } catch (e, st) {
      state = prev; // rollback
      state = AsyncValue.error(e, st);
    }
  }
}

List<ClassEnrollment> _upsert(List<ClassEnrollment> list,ClassEnrollment value) {
  final i = list.indexWhere((e) => e.id == value.id);
  if (i == -1) return [...list, value];
  final copy = [...list];
  copy[i] = value;
  return copy;
}

final classEnrollmentVMProvider = StateNotifierProvider.autoDispose<
  ClassEnrollmentViewModel, AsyncValue<List<ClassEnrollment>>>((ref) {
    final find = ref.read(findClassEnrollmentByUserIdProvider);
    final save = ref.read(saveClassEnrollmentProvider);
    return ClassEnrollmentViewModel(find, save);
  });
