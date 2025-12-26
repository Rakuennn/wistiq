import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/data/repositories/tag/tag_repository_hive.dart';
import 'package:wistiq_project/src/presentation/mappers/tag_presentation_mapper.dart';
import 'package:wistiq_project/src/presentation/state_controller/tag/model/tag_controller_model.dart';

class TagController extends AsyncNotifier<List<TagControllerModel>> {
  @override
  FutureOr<List<TagControllerModel>> build() async {
    return await ref
        .read(tagRepositoryProvider)
        .fetchTags()
        .then((tags) => tags.map((tag) => tag.toControllerModel()).toList());
  }

  FutureOr<int> createTag({required String name}) async {
    final newTagId = await ref.read(tagRepositoryProvider).createTag(name);
    ref.invalidateSelf();
    return newTagId;
  }

  FutureOr<void> deleteTag(int tagId) async {
    await ref.read(tagRepositoryProvider).deleteTag(tagId);
    ref.invalidateSelf();
  }
}

final tagControllerProvider =
    AsyncNotifierProvider<TagController, List<TagControllerModel>>(
      TagController.new,
    );
