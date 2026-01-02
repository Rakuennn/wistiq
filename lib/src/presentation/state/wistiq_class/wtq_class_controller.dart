import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/models/deck_enrollment_model.dart';
import 'package:wistiq_project/src/data/repositories/wistiq_class/wistiq_class_repository_hive.dart';
import 'package:wistiq_project/src/domain/usecases/deck/create_deck_use_case.dart';
import 'package:wistiq_project/src/presentation/state/user/user_controller.dart';
import 'package:wistiq_project/src/presentation/state/wistiq_class/model/wtq_controller_model.dart';

class WistiqClassController extends AsyncNotifier<WistiqClassControllerModel> {
  final int wtqClassId;
  WistiqClassController(this.wtqClassId);

  @override
  FutureOr<WistiqClassControllerModel> build() async {
    final wtqClassResult = await ref
        .read(wistiqClassRepositoryProvider)
        .fetchWistiqClassById(wtqClassId);

    return wtqClassResult.when(
      success: (wtqClass) => WistiqClassControllerModel(
        id: wtqClass.id,
        ownerId: wtqClass.ownerId,
        className: wtqClass.className,
        enrolledDecks: wtqClass.enrolledDecks,
        tags: wtqClass.tags,
        visibilityLevel: wtqClass.visibilityLevel,
      ),
      failure: (error) => throw error,
    );
  }

  Future<void> removeDeckFromWistiqClass({required int deckId}) async {
    final repo = ref.read(wistiqClassRepositoryProvider);
    final wtqClassResult = await repo.fetchWistiqClassById(wtqClassId);

    final wtqClass = wtqClassResult.when(
      success: (wtqClass) => wtqClass,
      failure: (error) => throw error,
    );

    final updatedDecks = wtqClass.enrolledDecks.where((d) => d.deckId != deckId).toList();
    final updateResult = await repo.updateWistiqClass(
      wtqClass.copyWith(enrolledDecks: updatedDecks),
    );
    updateResult.when(success: (_) => ref.invalidateSelf(), failure: (error) => throw error);
  }

  Future<void> createDeckInWistiqClass({required String deckName}) async {
    final userId = await ref.read(userControllerProvider.selectAsync((data) => data.id));

    final result = await ref
        .read(createDeckUseCaseProvider)
        .call(deckName: deckName, ownerId: userId);

    final newDeckId = result.when(success: (deckId) => deckId, failure: (error) => throw error);

    final repo = ref.read(wistiqClassRepositoryProvider);
    final wtqClassResult = await repo.fetchWistiqClassById(wtqClassId);

    final wtqClass = wtqClassResult.when(
      success: (wtqClass) => wtqClass,
      failure: (error) => throw error,
    );

    final newEnrollment = DeckEnrollmentModel(
      deckId: newDeckId,
      isFavorite: false,
      progress: 0,
      lastReviewedAt: DateTime.now(),
    );

    final updateResult = await repo.updateWistiqClass(
      wtqClass.copyWith(enrolledDecks: [...wtqClass.enrolledDecks, newEnrollment]),
    );

    updateResult.when(success: (_) => ref.invalidateSelf(), failure: (error) => throw error);
  }

  Future<void> addTagToWtqClass(int tagId) async {
    final repo = ref.read(wistiqClassRepositoryProvider);
    final wtqClassResult = await repo.fetchWistiqClassById(wtqClassId);

    final wtqClass = wtqClassResult.when(
      success: (wtqClass) => wtqClass,
      failure: (error) => throw error,
    );

    final updateResult = await repo.updateWistiqClass(
      wtqClass.copyWith(tags: [...wtqClass.tags, tagId]),
    );
    updateResult.when(success: (_) => ref.invalidateSelf(), failure: (error) => throw error);
  }

  Future<void> removeWtqClassTag(int tagId) async {
    final repo = ref.read(wistiqClassRepositoryProvider);
    final wtqClassResult = await repo.fetchWistiqClassById(wtqClassId);

    final wtqClass = wtqClassResult.when(
      success: (wtqClass) => wtqClass,
      failure: (error) => throw error,
    );

    final updateResult = await repo.updateWistiqClass(
      wtqClass.copyWith(tags: wtqClass.tags.where((id) => id != tagId).toList()),
    );

    updateResult.when(success: (_) => ref.invalidateSelf(), failure: (error) => throw error);
  }

  Future<void> toggleDeckEnrollmentFavorite({required int deckId}) async {
    final repo = ref.read(wistiqClassRepositoryProvider);
    final wtqClassResult = await repo.fetchWistiqClassById(wtqClassId);

    final wtqClass = wtqClassResult.when(
      success: (wtqClass) => wtqClass,
      failure: (error) => throw error,
    );

    final updatedDecks = wtqClass.enrolledDecks.map((d) {
      if (d.deckId == deckId) {
        return DeckEnrollmentModel(
          deckId: d.deckId,
          isFavorite: !d.isFavorite,
          progress: d.progress,
          lastReviewedAt: d.lastReviewedAt,
        );
      }
      return d;
    }).toList();

    final updateResult = await repo.updateWistiqClass(
      wtqClass.copyWith(enrolledDecks: updatedDecks),
    );
    updateResult.when(success: (_) => ref.invalidateSelf(), failure: (error) => throw error);
  }
}

final wistiqClassControllerProvider =
    AsyncNotifierProvider.family<WistiqClassController, WistiqClassControllerModel, int>(
      isAutoDispose: true,
      WistiqClassController.new,
    );
