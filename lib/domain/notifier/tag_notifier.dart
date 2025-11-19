import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/entities/tag_entity.dart';
import 'package:wistiq_project/domain/usecase/tag/create_tag.dart';
import 'package:wistiq_project/domain/usecase/tag/fetch_tags.dart';

// Single Source of Truth
class TagNotifier extends AsyncNotifier<List<TagEntity>> {
  @override
  FutureOr<List<TagEntity>> build() async {
    final fetchTags = ref.watch(fetchTagsProvider);
    final tags = await fetchTags();
    return tags;
  }

  FutureOr<int> createTag({required String name}) async {
    final newTag = await ref.read(createTagProvier)(name);
    await refetchTags();
    return newTag;
  }

  FutureOr<void> refetchTags() async {
    state = AsyncValue.data(await ref.read(fetchTagsProvider)());
  }
}

final tagNotiTagNotifierProvider = AsyncNotifierProvider<TagNotifier, List<TagEntity>>(
  TagNotifier.new,
);
