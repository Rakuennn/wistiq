import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/presentation/state_controller/deck/deck_controller.dart';
import 'package:wistiq_project/src/presentation/state_controller/deck/model/deck_tags_state_model.dart';
import 'package:wistiq_project/src/presentation/state_controller/tag/tag_controller.dart';

class DeckTags extends AsyncNotifier<List<DeckTagsStateModel>> {
  final int deckId;
  DeckTags(this.deckId);

  @override
  Future<List<DeckTagsStateModel>> build() async {
    final deckTags = await ref.watch(
      deckControllerProvider(deckId).selectAsync((data) => data.tags),
    );

    final tagController = await ref.watch(tagControllerProvider.future);

    final filteredTags = tagController
        .where((t) => deckTags.any((deckTagId) => deckTagId == t.id))
        .map((tag) => DeckTagsStateModel(tag.id, tag.name))
        .toList();

    return filteredTags;
  }

  Future<void> addTag(int tagId) async {
    await ref.read(deckControllerProvider(deckId).notifier).addTag(tagId);
  }

  Future<void> removeTag(int tagId) async {
    await ref.read(deckControllerProvider(deckId).notifier).removeTag(tagId);
  }
}

final deckTagsProvider = AsyncNotifierProvider.family<DeckTags, List<DeckTagsStateModel>, int>(
  DeckTags.new,
);

final selectedDeckTagIdsSetProvider = Provider.family<Set<int>, int>((ref, deckId) {
  final selectedTagsAsync = ref.watch(deckTagsProvider(deckId));
  final tagIdList = selectedTagsAsync.value?.map((tag) => tag.tagId).toSet() ?? {};

  return tagIdList;
});

final availableDeckTagsProvider = FutureProvider.family<List<DeckTagsStateModel>, int>((
  ref,
  deckId,
) async {
  final selectedTagIds = ref.watch(selectedDeckTagIdsSetProvider(deckId));
  final allTags = await ref.watch(tagControllerProvider.future);

  return allTags
      .map((tag) => DeckTagsStateModel(tag.id, tag.name))
      .where((tag) => !selectedTagIds.contains(tag.tagId))
      .toList();
});
