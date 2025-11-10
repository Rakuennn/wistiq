import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/models/tag_model.dart';
import 'package:wistiq_project/domain/usecase/tag/add_tag.dart';
import 'package:wistiq_project/domain/usecase/tag/fetch_tags.dart';
import 'package:wistiq_project/domain/usecase/tag/fetch_tags_by_ids.dart';
import 'package:wistiq_project/domain/usecase/tag/find_tag.dart';

class TagCardViewModel extends StateNotifier<AsyncValue<List<TagModel>>> {
  final AddTag _addTag;
  final FetchTags _fetchTags;
  final FindTag _findTag;
  final FetchTagsByIds _fetchTagsByIds;
  TagCardViewModel(this._addTag, this._fetchTags, this._findTag, this._fetchTagsByIds)
    : super(const AsyncValue.loading());

  Future<void> createTag(String tagName) async {
    try {
      final tagId = await _addTag(tagName);
      final tag = await _findTag(tagId);
      final current = state.value ?? [];
      state = AsyncValue.data([...current, tag]);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> loadTags() async {
    state = const AsyncLoading<List<TagModel>>().copyWithPrevious(state);
    try {
      final tags = await _fetchTags();
      state = AsyncValue.data(tags);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> loadTagsByIds(List<int> ids) async {
    state = const AsyncLoading<List<TagModel>>().copyWithPrevious(state);
    try {
      final tags = await _fetchTagsByIds(ids);
      state = AsyncValue.data(tags);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

final tagCardViewModelProvider = StateNotifierProvider<TagCardViewModel, AsyncValue<List<TagModel>>>(
  (ref) => TagCardViewModel(
    ref.read(addTagProvier),
    ref.read(fetchTagsProvider),
    ref.read(findTagProvider),
    ref.read(fetchTagsByIdsUseCaseProvider),
  ),
);
