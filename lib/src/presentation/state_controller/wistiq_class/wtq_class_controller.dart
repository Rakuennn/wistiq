import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/logging/app_logger.dart';
import 'package:wistiq_project/src/core/models/deck_enrollment_model.dart';
import 'package:wistiq_project/src/data/repositories/wistiq_class/wistiq_class_repository_hive.dart';
import 'package:wistiq_project/src/domain/use_cases/deck/create_deck_use_case.dart';
import 'package:wistiq_project/src/presentation/mappers/wistiq_class_presentation_mapper.dart';
import 'package:wistiq_project/src/presentation/state_controller/user/user_controller.dart';
import 'package:wistiq_project/src/presentation/state_controller/wistiq_class/model/wtq_controller_model.dart';

class WistiqClassController extends AsyncNotifier<WistiqClassControllerModel> {
  final int wtqClassId;
  WistiqClassController(this.wtqClassId);

  @override
  FutureOr<WistiqClassControllerModel> build() async {
    AppLogger.methodCall('WistiqClassController', 'build', params: {'wtqClassId': wtqClassId});

    final wtqClass = await ref.read(wistiqClassRepositoryProvider).fetchWistiqClassById(wtqClassId);
    if (wtqClass == null) {
      throw Exception('Wistiq Class not found');
    }
    return wtqClass.toControllerModel();
  }

  FutureOr<void> removeDeckFromWistiqClass({required int deckId}) async {
    AppLogger.methodCall(
      'WistiqClassController',
      'removeDeckFromWistiqClass',
      params: {'deckId': deckId},
    );

    final repo = ref.read(wistiqClassRepositoryProvider);
    final wtqClass = await repo.fetchWistiqClassById(wtqClassId);
    if (wtqClass == null) return;

    final updatedDecks = wtqClass.enrolledDecks.where((d) => d.deckId != deckId).toList();
    await repo.updateWistiqClass(wtqClass.copyWith(enrolledDecks: updatedDecks));
    ref.invalidateSelf();
  }

  FutureOr<void> createDeckInWistiqClass({required String deckName}) async {
    AppLogger.methodCall(
      'WistiqClassController',
      'createDeckInWistiqClass',
      params: {'deckName': deckName},
    );

    final userId = await ref.read(userControllerProvider.selectAsync((data) => data.id));

    final result = await ref
        .read(createDeckUseCaseProvider)
        .execute(deckName: deckName, ownerId: userId);

    await result.when(
      success: (newDeckId) async {
        final repo = ref.read(wistiqClassRepositoryProvider);
        final wtqClass = await repo.fetchWistiqClassById(wtqClassId);
        if (wtqClass == null) return;

        final newEnrollment = DeckEnrollmentModel(
          deckId: newDeckId,
          isFavorite: false,
          progress: 0,
          lastReviewedAt: DateTime.now(),
        );

        await repo.updateWistiqClass(
          wtqClass.copyWith(enrolledDecks: [...wtqClass.enrolledDecks, newEnrollment]),
        );

        ref.invalidateSelf();
      },
      failure: (error) {
        AppLogger.error('Failed to create deck', error: error);
      },
    );
  }

  FutureOr<void> addTagToWtqClass(int tagId) async {
    AppLogger.methodCall('WistiqClassController', 'addTagToWtqClass', params: {'tagId': tagId});

    final repo = ref.read(wistiqClassRepositoryProvider);
    final wtqClass = await repo.fetchWistiqClassById(wtqClassId);
    if (wtqClass == null) return;

    await repo.updateWistiqClass(wtqClass.copyWith(tags: [...wtqClass.tags, tagId]));
    ref.invalidateSelf();
  }

  FutureOr<void> removeWtqClassTag(int tagId) async {
    AppLogger.methodCall('WistiqClassController', 'removeWtqClassTag', params: {'tagId': tagId});

    final repo = ref.read(wistiqClassRepositoryProvider);
    final wtqClass = await repo.fetchWistiqClassById(wtqClassId);
    if (wtqClass == null) return;

    await repo.updateWistiqClass(
      wtqClass.copyWith(tags: wtqClass.tags.where((id) => id != tagId).toList()),
    );
    ref.invalidateSelf();
  }

  FutureOr<void> toggleDeckEnrollmentFavorite({required int deckId}) async {
    AppLogger.methodCall(
      'WistiqClassController',
      'toggleDeckEnrollmentFavorite',
      params: {'deckId': deckId},
    );

    final repo = ref.read(wistiqClassRepositoryProvider);
    final wtqClass = await repo.fetchWistiqClassById(wtqClassId);
    if (wtqClass == null) return;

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

    await repo.updateWistiqClass(wtqClass.copyWith(enrolledDecks: updatedDecks));
    ref.invalidateSelf();
  }
}

final wistiqClassControllerProvider =
    AsyncNotifierProvider.family<WistiqClassController, WistiqClassControllerModel, int>(
      isAutoDispose: true,
      WistiqClassController.new,
    );
