import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/entities/tag_entity.dart';
import 'package:wistiq_project/domain/service/tag_service.dart';

class TagController extends AsyncNotifier<List<TagEntity>> {
  @override
  FutureOr<List<TagEntity>> build() async {
    final tagService = ref.watch(tagServiceProvider);
    return await tagService.fetchTags();
  }

  FutureOr<int> createTag({required String name}) async {
    final newTag = await ref.read(tagServiceProvider).createTag(name);
    ref.invalidateSelf();
    return newTag;
  }

  FutureOr<void> deleteTag(int tagId) async {
    ref.invalidateSelf();
  }
}

final tagControllerProvider = AsyncNotifierProvider<TagController, List<TagEntity>>(
  TagController.new,
);
