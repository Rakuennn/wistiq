import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/presentation/state_controller/tag/tag_controller.dart';
import 'package:wistiq_project/src/presentation/state_controller/wistiq_class/model/wtq_tag_state_model.dart';
import 'package:wistiq_project/src/presentation/state_controller/wistiq_class/wtq_class_controller.dart';

class WistiqClassTagState extends AsyncNotifier<List<WtqPageTagStateModel>> {
  final int wtqClassId;

  WistiqClassTagState(this.wtqClassId);

  @override
  Future<List<WtqPageTagStateModel>> build() async {
    final wistiqClassTags = await ref.watch(
      wistiqClassControllerProvider(wtqClassId).selectAsync((data) => data.tags),
    );
    final allTags = await ref.watch(tagControllerProvider.future);

    final filteredTags = allTags
        .where((t) {
          return wistiqClassTags.any((wtqTagId) => wtqTagId == t.id);
        })
        .map((tag) => WtqPageTagStateModel(tag.id, tag.name))
        .toList();

    return filteredTags;
  }

  Future<void> createNewTag(String name) async {
    final tagNotifier = ref.read(tagControllerProvider.notifier);
    await tagNotifier.createTag(name: name);
  }

  Future<void> addTagToWtqClass(int tagId) async {
    final wtqClassNotifier = ref.read(wistiqClassControllerProvider(wtqClassId).notifier);
    await wtqClassNotifier.addTagToWtqClass(tagId);
  }

  Future<void> removeWtqClassTag(int tagId) async {
    final wtqClassNotifier = ref.read(wistiqClassControllerProvider(wtqClassId).notifier);
    await wtqClassNotifier.removeWtqClassTag(tagId);
  }
}

final wistiqClassTagsProvider =
    AsyncNotifierProvider.family<WistiqClassTagState, List<WtqPageTagStateModel>, int>(
      WistiqClassTagState.new,
      isAutoDispose: true,
    );

final selectedTagIdsSetProvider = Provider.family<Set<int>, int>((ref, wtqClassId) {
  final selectedTagsAsync = ref.watch(wistiqClassTagsProvider(wtqClassId));
  final tagIdList = selectedTagsAsync.value?.map((tag) => tag.tagId).toSet() ?? {};

  return tagIdList;
});

final availableTagsProvider = FutureProvider.family<List<WtqPageTagStateModel>, int>((
  ref,
  wtqClassId,
) async {
  final selectedTagIds = ref.watch(selectedTagIdsSetProvider(wtqClassId));
  final allTags = await ref.watch(tagControllerProvider.future);

  return allTags
      .map((tag) => WtqPageTagStateModel(tag.id, tag.name))
      .where((tag) => !selectedTagIds.contains(tag.tagId))
      .toList();
});
