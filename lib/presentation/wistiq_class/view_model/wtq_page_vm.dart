import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/usecase/class_enrollment/find_class_enroll_by_userid_classid.dart';
import 'package:wistiq_project/domain/usecase/tag/fetch_tags_by_ids.dart';
import 'package:wistiq_project/domain/usecase/user/find_first_user.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/find_wtq_class_by_id.dart';
import 'package:wistiq_project/presentation/wistiq_class/model/wtq_page_state.dart';
import 'package:wistiq_project/presentation/wistiq_class/model/wtq_tag_state.dart';

final wtqPageViewModelProvider = AsyncNotifierProvider.family.autoDispose<WtqPageViewModel, WtqPageState, int>(
  WtqPageViewModel.new,
);

class WtqPageViewModel extends AsyncNotifier<WtqPageState> {
  WtqPageViewModel(this.wtaClassId);

  final int wtaClassId;

  @override
  Future<WtqPageState> build() async {
    final findFirstUser = ref.read(findUserProvider);
    final findEnrollById = ref.read(findclassEnrollByidProvider);
    final findWtqClassById = ref.read(findWtqClassByIdProvider);
    final fetchTagsByIds = ref.read(fetchTagsByIdsUseCaseProvider);

    final user = await findFirstUser();
    final userId = user.id;
    final authorName = user.name;

    final wtqEnroll = await findEnrollById(userId, wtaClassId);

    if (wtqEnroll == null) {
      throw Exception(
        'Enrollment record not found for user $userId and class ID $wtaClassId.',
      ); //TODO Make Global Exception
    }

    final wtqClass = await findWtqClassById(wtqEnroll.classId);
    if (wtqClass == null) {
      throw Exception('Class details not found for ID ${wtqEnroll.classId}.'); //TODO Make Global Exception
    }

    final tagsDomain = await fetchTagsByIds(wtqClass.tags);
    final tags = tagsDomain.map((tag) => WtqPageTagState(tag.id, tag.tagName)).toList();

    return WtqPageState(
      className: wtqClass.className,
      authorName: authorName,
      isFavorite: wtqEnroll.isFavorite,
      visibility: wtqClass.visibility,
      wtqClassId: wtqClass.id,
      tags: tags,
    );
  }

  Future<void> refreshPage() async {
    ref.invalidateSelf();
    await future;
  }
}