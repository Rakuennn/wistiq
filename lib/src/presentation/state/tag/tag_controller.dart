import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/data/repositories/tag/tag_repository_hive.dart';
import 'package:wistiq_project/src/presentation/state/tag/model/tag_controller_model.dart';

class TagController extends AsyncNotifier<List<TagControllerModel>> {
  @override
  FutureOr<List<TagControllerModel>> build() async {
    final result = await ref.read(tagRepositoryProvider).fetchTags();
    return result.when(
      success: (tags) =>
          tags.map((tag) => TagControllerModel(id: tag.id, name: tag.tagName)).toList(),
      failure: (error) => throw error,
    );
  }

  FutureOr<int> createTag({required String name}) async {
    final newTagId = await ref.read(tagRepositoryProvider).createTag(name);
    ref.invalidateSelf();
    return newTagId.when(success: (id) => id, failure: (error) => throw error);
  }

  FutureOr<void> deleteTag(int tagId) async {
    final result = await ref.read(tagRepositoryProvider).deleteTag(tagId);
    result.when(
      success: (_) {
        ref.invalidateSelf();
      },
      failure: (error) => throw error,
    );
  }
}

final tagControllerProvider = AsyncNotifierProvider<TagController, List<TagControllerModel>>(
  TagController.new,
);
