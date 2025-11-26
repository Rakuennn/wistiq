import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/service/deck_service.dart';
import 'package:wistiq_project/presentation/state_controller/deck/model/deck_tags_model.dart';
import 'package:wistiq_project/presentation/state_controller/tag/tag_controller.dart';

class DeckTags extends AsyncNotifier<List<DeckTagsModel>> {
  final int deckId;
  DeckTags(this.deckId);

  @override
  Future<List<DeckTagsModel>> build() async {
    final deckService = ref.read(deckServiceProvider);
    final deck = await deckService.fetchDeckById(deckId);
    final tagController = await ref.watch(tagControllerProvider.future);
    final deckTags = deck.tags;
    final filteredTags = tagController
        .where((t) {
          return deckTags.any((deckTagId) => deckTagId == t.id);
        })
        .map((tag) => DeckTagsModel(tag.id, tag.tagName))
        .toList();
    return filteredTags;
  }

  Future<void> addTag(int tagId) async {
    final deckService = ref.read(deckServiceProvider);
    await deckService.addTagToDeck(deckId, tagId);
    ref.invalidateSelf();
  }

  Future<void> removeTag(int tagId) async {
    final deckService = ref.read(deckServiceProvider);
    await deckService.removeTagFromDeck(deckId, tagId);
    ref.invalidateSelf();
  }
}

final deckTagsProvider = AsyncNotifierProvider.family<DeckTags, List<DeckTagsModel>, int>(
  DeckTags.new,
);

final selectedDeckTagIdsSetProvider = Provider.family<Set<int>, int>((ref, deckId) {
  final selectedTagsAsync = ref.watch(deckTagsProvider(deckId));
  final tagIdList = selectedTagsAsync.value?.map((tag) => tag.tagId).toSet() ?? {};

  return tagIdList;
});

final availableDeckTagsProvider = FutureProvider.family<List<DeckTagsModel>, int>((
  ref,
  deckId,
) async {
  final selectedTagIds = ref.watch(selectedDeckTagIdsSetProvider(deckId));
  final allTags = await ref.watch(tagControllerProvider.future);

  return allTags
      .map((tag) => DeckTagsModel(tag.id, tag.tagName))
      .where((tag) => !selectedTagIds.contains(tag.tagId))
      .toList();
});
