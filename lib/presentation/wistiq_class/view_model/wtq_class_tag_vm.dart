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
    final wistiqClass = ref.watch(wistiqClassNotifierProvider(wtqClassId));
    final allTagsAsync = ref.watch(tagNotiTagNotifierProvider);

    final wistiqClassAsync = wistiqClass.when(
      data: (data) => data,
      loading: () => throw Exception("Loading wistiq class"),
      error: (e, s) => throw Exception("Error loading wistiq class:$e"),
    );
    final allTags = allTagsAsync.when(
      data: (data) => data,
      loading: () => throw Exception("Loading tags"),
      error: (e, s) => throw Exception("Error loading tags:$e"),
    );

    final filteredTags = allTags
        .where((t) {
          return wistiqClassAsync.tags.any((wtqTagId) => wtqTagId == t.id);
        })
        .map((tag) => WtqPageTagState(tag.id, tag.tagName))
        .toList();

    return filteredTags;
  }

  Future<void> createNewTag(String name) async {
    final tagNotifier = ref.read(tagNotiTagNotifierProvider.notifier);
    await tagNotifier.createTag(name: name);
  }

  Future<void> addTagToWtqClass(int tagId) async {
    final wtqClassNotifier = ref.read(wistiqClassNotifierProvider(wtqClassId).notifier);
    final wtqClass = ref.read(wistiqClassNotifierProvider(wtqClassId));

    wtqClass.when(
      data: (data) {
        final newTags = [...data.tags, tagId];
        wtqClassNotifier.updateWistiqClass(data.copyWith(tags: newTags));
      },
      error: (e, s) => throw Exception("Error loading wistiq class:$e"),
      loading: () => throw Exception("Loading wistiq class"),
    );
  }

  Future<void> removeTag(int wtqClassId, int tagId) async {
    final wtqClassNotifier = ref.read(wistiqClassNotifierProvider(wtqClassId).notifier);
    final wtqClass = ref.read(wistiqClassNotifierProvider(wtqClassId));

    wtqClass.when(
      data: (data) {
        final newTags = data.tags.where((element) => element != tagId).toList();
        wtqClassNotifier.updateWistiqClass(data.copyWith(tags: newTags));
      },
      error: (e, s) => throw Exception("Error loading wistiq class:$e"),
      loading: () => throw Exception("Loading wistiq class"),
    );
  }

  Future<void> refreshTags() async {
    ref.invalidateSelf();
  }
}

final wistiqClassTagsProvider =
    AsyncNotifierProvider.family<WistiqClassTagViewModel, List<WtqPageTagState>, int>(
      WistiqClassTagViewModel.new,
      isAutoDispose: true,
    );
