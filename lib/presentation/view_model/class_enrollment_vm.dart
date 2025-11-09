import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/models/class_enrollment_model.dart';
import 'package:wistiq_project/domain/usecase/class_enrollment/find_class_enrollment_by_user_id.dart';
import 'package:wistiq_project/domain/usecase/class_enrollment/save_class_enrollment.dart';

class ClassEnrollmentVM
    extends StateNotifier<AsyncValue<List<ClassEnrollmentModel>>> {
  final FindClassEnrollmentByUserId _findClassEnrollmentByUserId;
  final SaveClassEnrollment _saveClassEnrollment;

  ClassEnrollmentVM(
    this._findClassEnrollmentByUserId,
    this._saveClassEnrollment,
  ) : super(const AsyncValue.loading());

  Future<void> loadClassEnrollment(int userKey) async {
    state = const AsyncLoading<List<ClassEnrollmentModel>>().copyWithPrevious(state);
    try { 
      final classEnrollmentList = await _findClassEnrollmentByUserId(userKey);
      state = AsyncValue.data(classEnrollmentList);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> addOrUpdateEnrollment(ClassEnrollmentModel enrollment) async {
    //Optimistic update
    final prev = state;
    final current = state.value ?? const <ClassEnrollmentModel>[];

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

String _key(ClassEnrollmentModel e) => '${e.userId}:${e.classId}';

List<ClassEnrollmentModel> _upsert(
  List<ClassEnrollmentModel> list,
  ClassEnrollmentModel value,
) {
  final key = _key(value);
  final i = list.indexWhere((e) => _key(e) == key);
  if (i == -1) return [...list, value];
  final copy = [...list];
  copy[i] = value;
  return copy;
}

final classEnrollmentVMProvider =
    StateNotifierProvider.autoDispose<
      ClassEnrollmentVM,
      AsyncValue<List<ClassEnrollmentModel>>
    >((ref) {
      final find = ref.read(findClassEnrollmentByUserIdProvider);
      final save = ref.read(saveClassEnrollmentProvider);
      return ClassEnrollmentVM(find, save);
    });
