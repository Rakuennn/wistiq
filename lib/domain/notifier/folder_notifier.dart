import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/entities/wistiq_class_entity.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/create_wtq_class.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/delete_wtq_class.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/fetch_wtq_classes.dart';

// Single Source of Truth
class FolderNotifier extends AsyncNotifier<List<WistiqClassEntity>> {
  @override
  Future<List<WistiqClassEntity>> build() async {
    final fetchWistiqClasses = ref.watch(fetchWtqClassesProvider);

    return await fetchWistiqClasses();
  }

  FutureOr<int> createWistiqClass({required String className, required int ownerId}) async {
    int newWtqClassId = await ref.read(createWtqClassProvider)(className: className, ownerId: ownerId);
    await refetchWistiqClasses();
    return newWtqClassId;
  }

  FutureOr<void> refetchWistiqClasses() async {
    state = AsyncValue.data(await ref.read(fetchWtqClassesProvider)());
  }

  FutureOr<void> deleteWistiqClass({required int classId}) async {
    await ref.read(deleteWtqClassProvider)(classId: classId);
    await refetchWistiqClasses();
  }
}

final folderNotifierProvider = AsyncNotifierProvider<FolderNotifier, List<WistiqClassEntity>>(
  FolderNotifier.new,
);
