import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/usecase/class_enrollment/find_class_enroll_by_userid_classid.dart';
import 'package:wistiq_project/domain/usecase/tag/fetch_tags_by_ids.dart';
import 'package:wistiq_project/domain/usecase/user/find_first_user.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/find_wtq_class_by_id.dart';
import 'package:wistiq_project/presentation/view/wistiq_class/model/wtq_page_state.dart';

class WtqPageViewModel extends StateNotifier<AsyncValue<WtqPageState>> {
  final FindWtqClassById _findWtqClassById;
  final FindFirstUser _findFirstUser;
  final FetchTagsByIds _fetchTagsByIds;
  final FindClassEnrollById _findClassEnrollById;

  WtqPageViewModel(this._findWtqClassById, this._findFirstUser, this._fetchTagsByIds, this._findClassEnrollById)
    : super(const AsyncValue.loading());

  Future<void> loadWtqPage(int wtaClassId) async {
    try {
      state = const AsyncValue.loading();

      final user = await _findFirstUser();
      final wtqEnroll = await _findClassEnrollById(user.id, wtaClassId);
      final wtqClass = await _findWtqClassById(wtqEnroll!.classId);
      final tags = await _fetchTagsByIds(wtqClass!.tags);

      state = AsyncValue.data(
        WtqPageState(
          className: wtqClass.className,
          authorName: user.name,
          isFavorite: wtqEnroll.isFavorite,
          visibility: wtqClass.visibility,
          wtqClassId: wtqClass.id,
          tags: tags.map((tag)=> WtqPageTag(tag.id,tag.tagName)).toList(),
        ),
      );
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

final wtqPageViewModelProvider = StateNotifierProvider
    .family<WtqPageViewModel, AsyncValue<WtqPageState>, int>((ref, wtqClassId) {
  final findWtqClassById = ref.watch(findWtqClassByIdProvider);
  final findFirstUser    = ref.watch(findUserProvider);
  final fetchTagsByIds   = ref.watch(fetchTagsByIdsUseCaseProvider);
  final findEnrollById   = ref.watch(findclassEnrollByidProvider);

  final vm = WtqPageViewModel(findWtqClassById, findFirstUser, fetchTagsByIds, findEnrollById);
  vm.loadWtqPage(wtqClassId);
  return vm;
});
