import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/usecase/tag/fetch_tags.dart';
import 'package:wistiq_project/domain/usecase/tag/create_tag.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/fetch_wtq_class_by_id.dart';
import 'package:wistiq_project/presentation/wistiq_class/model/wtq_tag_state.dart';
import 'package:wistiq_project/presentation/wistiq_class/view_model/wtq_page_vm.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/update_wtq_class.dart';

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
      await createTag(name);
      refreshTags();
    } catch (e) {
      print('Error creating new tag: $e');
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

      wtqClass.tags.add(tagId);
      await updateWtqClass(wtqClass);
      // ref.invalidate(wtqPageViewModelProvider(wtqClassId));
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

      wtqClass.tags.remove(tagId);
      await updateWtqClass(wtqClass);
      // ref.invalidate(wtqPageViewModelProvider(wtqClassId));
    } catch (e) {
      print('error removing tag: $e');
    }
  }

  Future<void> refreshTags() async {
    ref.invalidateSelf();
    await future;
  }
}
