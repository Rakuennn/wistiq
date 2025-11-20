import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/notifier/tag_notifier.dart';
import 'package:wistiq_project/domain/notifier/wistiq_class_notifier.dart';
import 'package:wistiq_project/presentation/wistiq_class/model/wtq_tag_state.dart';

class WistiqClassTagViewModel extends AsyncNotifier<List<WtqPageTagState>> {
  final int wtqClassId;

  WistiqClassTagViewModel(this.wtqClassId);

  @override
  Future<List<WtqPageTagState>> build() async {
    final wistiqClass = await ref.watch(wistiqClassNotifierProvider(wtqClassId).future);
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
    final wtqClassNotifier = ref.read(wistiqClassNotifierProvider(wtqClassId).notifier);
    final wistiqClass = await ref.read(wistiqClassNotifierProvider(wtqClassId).future);

    final newTags = [...wistiqClass.tags, tagId];
    await wtqClassNotifier.updateWistiqClass(wistiqClass.copyWith(tags: newTags));
  }

  Future<void> removeTag(int tagId) async {
    final wtqClassNotifier = ref.read(wistiqClassNotifierProvider(wtqClassId).notifier);
    final wistiqClass = await ref.read(wistiqClassNotifierProvider(wtqClassId).future);

    final newTags = wistiqClass.tags.where((element) => element != tagId).toList();
    await wtqClassNotifier.updateWistiqClass(wistiqClass.copyWith(tags: newTags));
  }
}

final wistiqClassTagsProvider =
    AsyncNotifierProvider.family<WistiqClassTagViewModel, List<WtqPageTagState>, int>(
      WistiqClassTagViewModel.new,
      isAutoDispose: true,
    );

final availableTagsProvider = FutureProvider.family<List<WtqPageTagState>, Set<int>>((
  ref,
  selectedTagIds,
) async {
  final allTags = await ref.watch(tagNotifierProvider.future);
  return allTags
      .map((tag) => WtqPageTagState(tag.id, tag.tagName))
      .where((tag) => !selectedTagIds.contains(tag.tagId))
      .toList();
});
