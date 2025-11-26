import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/entities/tag_entity.dart';
import 'package:wistiq_project/domain/service/tag_service.dart';

// Single Source of Truth
class TagNotifier extends AsyncNotifier<List<TagEntity>> {
  @override
  FutureOr<List<TagEntity>> build() async {
    final tagService = ref.watch(tagServiceProvider);
    return await tagService.fetchTags();
  }

  FutureOr<int> createTag({required String name}) async {
    final newTag = await ref.read(tagServiceProvider).createTag(name);
    await refetchTags();
    return newTag;
  }

  FutureOr<void> refetchTags() async {
    state = AsyncValue.data(await ref.read(tagServiceProvider).fetchTags());
  }
}

final tagControllerProvider = AsyncNotifierProvider<TagNotifier, List<TagEntity>>(TagNotifier.new);
