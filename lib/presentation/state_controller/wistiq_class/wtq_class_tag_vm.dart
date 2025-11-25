import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/presentation/state_controller/tag/tag_controller.dart';
import 'package:wistiq_project/presentation/state_controller/wistiq_class/model/wtq_tag_state.dart';
import 'package:wistiq_project/presentation/state_controller/wistiq_class/wtq_class_controller.dart';

class WistiqClassTagViewModel extends AsyncNotifier<List<WtqPageTagState>> {
  final int wtqClassId;

  WistiqClassTagViewModel(this.wtqClassId);

  @override
  Future<List<WtqPageTagState>> build() async {
    final wistiqClass = await ref.watch(wistiqClassControllerProvider(wtqClassId).future);
    final allTags = await ref.watch(tagNotifierProvider.future);

    final filteredTags = allTags
        .where((t) {
          return wistiqClass.tags.any((wtqTagId) => wtqTagId == t.id);
        })
        .map((tag) => WtqPageTagState(tag.id, tag.tagName))
        .toList();

    return filteredTags;
  }

  Future<void> createNewTag(String name) async {
    final tagNotifier = ref.read(tagNotifierProvider.notifier);
    await tagNotifier.createTag(name: name);
  }

  Future<void> addTagToWtqClass(int tagId) async {
    final wtqClassNotifier = ref.read(wistiqClassControllerProvider(wtqClassId).notifier);
    final currentWtqClass = await ref.read(wistiqClassControllerProvider(wtqClassId).future);

    final prevWtqClassAsync = ref.read(wistiqClassControllerProvider(wtqClassId));

    final newTags = [...currentWtqClass.tags, tagId];
    final optimisticWtqClass = currentWtqClass.copyWith(tags: newTags);

    wtqClassNotifier.updateState(optimisticWtqClass);

    try {
      await wtqClassNotifier.updateWistiqClass(optimisticWtqClass);
    } catch (e) {
      wtqClassNotifier.rollbackState(prevWtqClassAsync);

      rethrow;
    }
  }

  Future<void> removeWtqClassTag(int tagId) async {
    final wtqClassNotifier = ref.read(wistiqClassControllerProvider(wtqClassId).notifier);
    final wtqClass = await ref.read(wistiqClassControllerProvider(wtqClassId).future);

    final prevWtqClassAsync = ref.read(wistiqClassControllerProvider(wtqClassId));

    final newTags = wtqClass.tags.where((element) => element != tagId).toList();
    final optimisticWtqClass = wtqClass.copyWith(tags: newTags);

    wtqClassNotifier.updateState(optimisticWtqClass);

    try {
      await wtqClassNotifier.updateWistiqClass(optimisticWtqClass);
    } catch (e) {
      wtqClassNotifier.rollbackState(prevWtqClassAsync);

      rethrow;
    }
  }
}

final wistiqClassTagsProvider =
    AsyncNotifierProvider.family<WistiqClassTagViewModel, List<WtqPageTagState>, int>(
      WistiqClassTagViewModel.new,
      isAutoDispose: true,
    );

final selectedTagIdsSetProvider = Provider.family<Set<int>, int>((ref, wtqClassId) {
  final selectedTagsAsync = ref.watch(wistiqClassTagsProvider(wtqClassId));
  final tagIdList = selectedTagsAsync.value?.map((tag) => tag.tagId).toSet() ?? {};

  return tagIdList;
});

final availableTagsProvider = FutureProvider.family<List<WtqPageTagState>, int>((
  ref,
  wtqClassId,
) async {
  final selectedTagIds = ref.watch(selectedTagIdsSetProvider(wtqClassId));
  final allTags = await ref.watch(tagNotifierProvider.future);

  return allTags
      .map((tag) => WtqPageTagState(tag.id, tag.tagName))
      .where((tag) => !selectedTagIds.contains(tag.tagId))
      .toList();
});
