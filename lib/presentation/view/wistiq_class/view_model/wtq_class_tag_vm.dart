import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/usecase/tag/fetch_tags.dart';
import 'package:wistiq_project/presentation/view/wistiq_class/model/wtq_page_state.dart';

class WistiqClassTagViewModel extends AutoDisposeAsyncNotifier<List<WtqPageTag>> {
  @override
  Future<List<WtqPageTag>> build() async {
    final fetchTags = ref.read(fetchTagsProvider);
    final tags = await fetchTags();

    return tags.map((tag) => WtqPageTag(tag.id, tag.tagName)).toList();
  }

  Future<void> refreshTags() async {
    ref.invalidateSelf();
    await future;
  }
}

final wistiqClassTagsProvider = AsyncNotifierProvider.autoDispose<WistiqClassTagViewModel, List<WtqPageTag>>(
  WistiqClassTagViewModel.new,
);
