import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/usecase/tag/fetch_tags_by_ids.dart';
import 'package:wistiq_project/presentation/view/wistiq_class/model/wtq_page_state.dart';

class WistiqClassTagViewModel extends AutoDisposeFamilyAsyncNotifier<List<WtqPageTag>, List<int>> {

  @override
  Future<List<WtqPageTag>> build(List<int> ids) async {
    if (ids.isEmpty) {
      return const [];
    }

    final fetchTagsByIds = ref.read(fetchTagsByIdsUseCaseProvider);

    final tags = await fetchTagsByIds(ids);

    return tags.map((tag) => WtqPageTag(tag.id, tag.tagName)).toList();
  }

  Future<void> refreshTags() async {
    ref.invalidateSelf();
    await future; 
  }
}

final wistiqClassTagsProvider = AsyncNotifierProvider.family.autoDispose<
    WistiqClassTagViewModel, 
    List<WtqPageTag>,        
    List<int>                
>(WistiqClassTagViewModel.new);
