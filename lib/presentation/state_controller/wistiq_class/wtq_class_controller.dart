// Single Source of Truth
import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/entities/wistiq_class_entity.dart';
import 'package:wistiq_project/domain/service/deck_service.dart';
import 'package:wistiq_project/domain/service/wistiq_class_service.dart';
import 'package:wistiq_project/presentation/state_controller/user_controller.dart';

class WistiqClassController extends AsyncNotifier<WistiqClassEntity> {
  final int wtqId;
  WistiqClassController(this.wtqId);

  @override
  FutureOr<WistiqClassEntity> build() async {
    final wistiqClassService = ref.watch(wistiqClassServiceProvider);
    final fetchWistiqClasses = await wistiqClassService.fetchWistiqClassById(wtqId);
    return fetchWistiqClasses;
  }

  FutureOr<void> updateWistiqClass(WistiqClassEntity wistiqClass) async {
    final wistiqClassService = ref.read(wistiqClassServiceProvider);
    await wistiqClassService.updateWistiqClass(wistiqClass);
  }

  FutureOr<void> addDeckToWistiqClass({required int deckId}) async {
    final wistiqClassService = ref.read(wistiqClassServiceProvider);
    await wistiqClassService.addWtqDeck(deckId: deckId, wtqId: wtqId);
    ref.invalidateSelf();
  }

  FutureOr<void> removeDeckFromWistiqClass({required int deckId}) async {
    final wistiqClassService = ref.read(wistiqClassServiceProvider);
    await wistiqClassService.removeWtqDeck(deckId: deckId, wtqId: wtqId);
    ref.invalidateSelf();
  }

  FutureOr<void> createDeckInWistiqClass({required String deckName}) async {
    final userControllerData = await ref.watch(userControllerProvider.future);

    final deckService = ref.read(deckServiceProvider);
    final newDeckId = await deckService.createDeck(
      newDeckName: deckName,
      ownerId: userControllerData.id,
    );

    final wistiqClassService = ref.read(wistiqClassServiceProvider);
    await wistiqClassService.addWtqDeck(deckId: newDeckId, wtqId: wtqId);
    ref.invalidateSelf();
  }

  FutureOr<void> addTagToWtqClass(int tagId) async {
    final wistiqClassService = ref.read(wistiqClassServiceProvider);
    final currentWtqClass = state.value!;

    if (currentWtqClass.tags.contains(tagId)) return;

    final newTags = [...currentWtqClass.tags, tagId];
    final updatedWtqClass = currentWtqClass.copyWith(tags: newTags);

    // Optimistic update
    state = AsyncValue.data(updatedWtqClass);

    try {
      await wistiqClassService.updateWistiqClass(updatedWtqClass);
    } catch (e) {
      // Rollback
      state = AsyncValue.data(currentWtqClass);
      rethrow;
    }
  }

  FutureOr<void> removeWtqClassTag(int tagId) async {
    final wistiqClassService = ref.read(wistiqClassServiceProvider);
    final currentWtqClass = state.value!;

    if (!currentWtqClass.tags.contains(tagId)) return;

    final newTags = currentWtqClass.tags.where((id) => id != tagId).toList();
    final updatedWtqClass = currentWtqClass.copyWith(tags: newTags);

    // Optimistic update
    state = AsyncValue.data(updatedWtqClass);

    try {
      await wistiqClassService.updateWistiqClass(updatedWtqClass);
    } catch (e) {
      // Rollback
      state = AsyncValue.data(currentWtqClass);
      rethrow;
    }
  }

  FutureOr<void> toggleDeckFavorite({required int deckId}) async {
    final wistiqClassService = ref.read(wistiqClassServiceProvider);
    final currentWtqClass = state.value!;

    final updatedEnrolledDecks = currentWtqClass.enrolledDecks.map((deck) {
      if (deck.deckId == deckId) {
        return deck.copyWith(isFavorite: !deck.isFavorite);
      }
      return deck;
    }).toList();

    final updatedWtqClass = currentWtqClass.copyWith(enrolledDecks: updatedEnrolledDecks);

    // Optimistic update
    state = AsyncValue.data(updatedWtqClass);

    try {
      await wistiqClassService.toggleFavorite(deckId: deckId, wtqId: wtqId);
    } catch (e) {
      // Rollback
      state = AsyncValue.data(currentWtqClass);
      rethrow;
    }
  }

  void updateState(WistiqClassEntity newState) {
    state = AsyncValue.data(newState);
  }

  void rollbackState(AsyncValue<WistiqClassEntity> prevState) {
    state = prevState;
  }

  void refetch() {
    ref.invalidateSelf();
  }
}

final wistiqClassControllerProvider =
    AsyncNotifierProvider.family<WistiqClassController, WistiqClassEntity, int>(
      isAutoDispose: true,
      WistiqClassController.new,
    );
