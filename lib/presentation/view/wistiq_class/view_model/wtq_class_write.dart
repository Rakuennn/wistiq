import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/usecase/tag/add_tag.dart';
import 'package:wistiq_project/presentation/view/wistiq_class/view_model/wtq_page_vm.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/_wistiq_clss.dart';
import 'package:wistiq_project/domain/usecase/wistiq_class/update_wtq_class.dart';
import 'package:wistiq_project/presentation/view/wistiq_class/view_model/wtq_class_tag_vm.dart';

class WtqClassWrite extends AutoDisposeNotifier<void> {
  @override
  void build() {}

  Future<void> createNewTag(String name) async {
    final addTag = ref.read(addTagProvier);

    try {
      await addTag(name);
      ref.invalidate(wistiqClassTagsProvider);
    } catch (e) {
      print('Error creating new tag: $e');
    }
  }

  Future<void> addTag(int wtqClassId, int tagId) async {
    final updateWtqClass = ref.read(updateWtqClassProvider);
    final findWtqClass = ref.read(findWtqClassByIdProvider);

    try {
      final wtqClass = await findWtqClass(wtqClassId);
      if (wtqClass == null) {
        throw Exception('Class not found');
      }

      wtqClass.tags.add(tagId);
      await updateWtqClass(wtqClass);
      ref.invalidate(wtqPageViewModelProvider(wtqClassId));
    } catch (e) {
      print('error adding tag: $e');
    }
  }

  Future<void> removeTag(int wtqClassId, int tagId) async {
    final updateWtqClass = ref.read(updateWtqClassProvider);
    final findWtqClass = ref.read(findWtqClassByIdProvider);

    try {
      final wtqClass = await findWtqClass(wtqClassId);
      if (wtqClass == null) {
        throw Exception('Class not found');
      }

      wtqClass.tags.remove(tagId);
      await updateWtqClass(wtqClass);
      ref.invalidate(wtqPageViewModelProvider(wtqClassId));
    } catch (e) {
      print('error removing tag: $e');
    }
  }
}

final wtqClassWriteProvider = NotifierProvider.autoDispose<WtqClassWrite, void>(WtqClassWrite.new);
