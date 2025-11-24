import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/service/wistiq_class_service.dart';
import 'package:wistiq_project/presentation/state_controller/tag/tag_controller.dart';
import 'package:wistiq_project/presentation/state_controller/wistiq_class/model/wtq_tag_state.dart';

class WistiqClassTagViewModel extends AsyncNotifier<List<WtqPageTagState>> {
  final int wtqClassId;

  WistiqClassTagViewModel(this.wtqClassId);

  @override
  Future<List<WtqPageTagState>> build() async {
    final wistiqClassService = ref.watch(wistiqClassServiceProvider);
    final allTags = await ref.watch(tagNotifierProvider.future);

    final wistiqClass = await wistiqClassService.fetchWistiqClassById(wtqClassId);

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
    final wistiqClassService = ref.read(wistiqClassServiceProvider);
    final currentWtqClass = await wistiqClassService.fetchWistiqClassById(wtqClassId);

    if (currentWtqClass.tags.contains(tagId)) return;

    final newTags = [...currentWtqClass.tags, tagId];
    final updatedWtqClass = currentWtqClass.copyWith(tags: newTags);

    await wistiqClassService.updateWistiqClass(updatedWtqClass);
    ref.invalidateSelf();
  }

  Future<void> removeWtqClassTag(int tagId) async {
    final wistiqClassService = ref.read(wistiqClassServiceProvider);
    final currentWtqClass = await wistiqClassService.fetchWistiqClassById(wtqClassId);

    if (!currentWtqClass.tags.contains(tagId)) return;

    final newTags = currentWtqClass.tags.where((id) => id != tagId).toList();
    final updatedWtqClass = currentWtqClass.copyWith(tags: newTags);

    await wistiqClassService.updateWistiqClass(updatedWtqClass);
    ref.invalidateSelf();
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
