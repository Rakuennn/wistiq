import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/entities/wistiq_class_entity.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/fetch_wtq_class_by_id.dart';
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
    await refetchWistiqClasses();
  }

  FutureOr<void> refetchWistiqClasses() async {
    state = AsyncValue.data(await ref.read(fetchWtqClassByIdProvider)(wtqId));
  }
}

final wistiqClassNotifierProvider =
    AsyncNotifierProvider.family<WistiqClassNotifier, WistiqClassEntity, int>(
      WistiqClassNotifier.new,
    );
