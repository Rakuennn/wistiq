import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/entities/wistiq_class_entity.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/add_wtq_deck.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/fetch_wtq_class_by_id.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/remove_wtq_deck.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/update_wtq_class.dart';

// Single Source of Truth
class WistiqClassNotifier extends AsyncNotifier<WistiqClassEntity> {
  final int wtqId;
  WistiqClassNotifier(this.wtqId);

  @override
  FutureOr<WistiqClassEntity> build() async {
    final fetchWistiqClasses = await ref.watch(fetchWtqClassByIdProvider)(wtqId);
    return fetchWistiqClasses;
  }

  FutureOr<void> updateWistiqClass(WistiqClassEntity wistiqClass) async {
    await ref.read(updateWtqClassProvider)(wistiqClass);
  }

  FutureOr<void> addDeckToWistiqClass({required int deckId}) async {
    await ref.read(addWtqDeckProvider)(deckId: deckId,wtqId: wtqId);
  }

  FutureOr<void> removeDeckFromWistiqClass({required int deckId}) async {
    await ref.read(removeWtqDeckProvider)(deckId: deckId,wtqId: wtqId);
  }

  // FutureOr<void> refetchWistiqClasses() async {
  //   state = AsyncValue.data(await ref.read(fetchWtqClassByIdProvider)(wtqId));
  // }

  void updateState(WistiqClassEntity newState) {
    state = AsyncValue.data(newState);
  }

  void rollbackState(AsyncValue<WistiqClassEntity> prevState) {
    state = prevState;
  }
}

final wistiqClassNotifierProvider =
    AsyncNotifierProvider.family<WistiqClassNotifier, WistiqClassEntity, int>(
      WistiqClassNotifier.new,
    );
