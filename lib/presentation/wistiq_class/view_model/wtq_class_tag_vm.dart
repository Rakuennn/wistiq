import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/usecase/tag/fetch_tag_by_id.dart';
import 'package:wistiq_project/domain/usecase/tag/fetch_tags.dart';
import 'package:wistiq_project/domain/usecase/tag/create_tag.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/fetch_wtq_class_by_id.dart';
import 'package:wistiq_project/presentation/wistiq_class/model/wtq_tag_state.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/update_wtq_class.dart';
import 'package:wistiq_project/presentation/wistiq_class/view_model/wtq_page_vm.dart';

final wistiqClassTagsProvider = AsyncNotifierProvider<WistiqClassTagViewModel, List<WtqPageTagState>>(
  WistiqClassTagViewModel.new,
  isAutoDispose: true
);

class WistiqClassTagViewModel extends AsyncNotifier<List<WtqPageTagState>> {
  @override
  Future<List<WtqPageTagState>> build() async {
    final fetchTags = ref.read(fetchTagsProvider);
    final tags = await fetchTags();

    return tags.map((tag) => WtqPageTagState(tag.id, tag.tagName)).toList();
  }

  Future<void> createNewTag(String name) async {
    final createTag = ref.read(createTagProvier);

    try {
    final newTagId = await createTag(name);
    final fetchtag = await ref.read(fetchTagByIdProvider)(newTagId);
    final newTagState = WtqPageTagState(fetchtag.id, fetchtag.tagName);

    final currentState = await future;
    state = AsyncData([...currentState, newTagState]);

  } catch (e, st) {
    state = AsyncError(e, st); 
  }
  }

  Future<void> addTagToWtqClass(int wtqClassId, int tagId) async {
    final updateWtqClass = ref.read(updateWtqClassProvider);
    final findWtqClass = ref.read(fetchWtqClassByIdProvider);

    try {
      final wtqClass = await findWtqClass(wtqClassId);
      if (wtqClass == null) {
        throw Exception('Class not found');
      }
      final newWtqClass = wtqClass.copyWith(tags: [...wtqClass.tags, tagId]);
      await updateWtqClass(newWtqClass);
      ref.invalidate(wtqPageViewModelProvider(wtqClassId));
    } catch (e) {
      print('error adding tag: $e');
    }
  }

  Future<void> removeTag(int wtqClassId, int tagId) async {
    final updateWtqClass = ref.read(updateWtqClassProvider);
    final findWtqClass = ref.read(fetchWtqClassByIdProvider);

    try {
      final wtqClass = await findWtqClass(wtqClassId);
      if (wtqClass == null) {
        throw Exception('Class not found');
      }

      final newWtqClass = wtqClass.copyWith(tags: wtqClass.tags.where((id) => id != tagId).toList());
      await updateWtqClass(newWtqClass);
      ref.invalidate(wtqPageViewModelProvider(wtqClassId));
    } catch (e) {
      print('error removing tag: $e');
    }
  }

  Future<void> refreshTags() async {
    ref.invalidateSelf();
    await future;
  }
}
