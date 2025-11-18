import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/presentation/%E0%B8%B5user/view_model/user_provider.dart';
import 'package:wistiq_project/domain/usecase/tag/fetch_tags_by_ids.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/fetch_wtq_class_by_id.dart';
import 'package:wistiq_project/presentation/wistiq_class/model/wtq_page_state.dart';
import 'package:wistiq_project/presentation/wistiq_class/model/wtq_tag_state.dart';

final wtqPageViewModelProvider = AsyncNotifierProvider.family
    .autoDispose<WtqPageViewModel, WtqPageState, int>(WtqPageViewModel.new);

class WtqPageViewModel extends AsyncNotifier<WtqPageState> {
  WtqPageViewModel(this.wtaClassId);

  final int wtaClassId;

  @override
  Future<WtqPageState> build() async {
    final user = await ref.watch(userProvider.future);
    final findWtqClassById = ref.read(fetchWtqClassByIdProvider);
    final fetchTagsByIds = ref.read(fetchTagsByIdsProvider);
    final wtqClass = await findWtqClassById(wtaClassId);

    if (wtqClass == null) {
      throw Exception(
        'Enrollment record not found for user ${user.id} and class ID $wtaClassId.', //TODO Make Global Exception
      );
    }

    final wtqEnroll = user.enrolledClasses.firstWhere(
      (enroll) => enroll.classId == wtqClass.id,
      orElse: () => throw Exception(
        'User enrollment not found for class ID $wtaClassId.', //TODO Make Global Exception
      ),
    );

    final tagsDomain = await fetchTagsByIds(wtqClass.tags);
    final tags = tagsDomain.map((tag) => WtqPageTagState(tag.id, tag.tagName)).toList();

    return WtqPageState(
      className: wtqClass.className,
      authorName: user.name,
      isFavorite: wtqEnroll.isFavorite,
      visibilityLevel: wtqClass.visibilityLevel,
      wtqClassId: wtqClass.id,
      tags: tags,
    );
  }

  Future<void> refreshPage() async {
    ref.invalidateSelf();
    await future;
  }
}
