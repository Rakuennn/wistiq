import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/presentation/view/wistiq_class/wistiq_class_page.dart';
import 'package:wistiq_project/presentation/view_model/class_enrollment_vm.dart';
import 'package:wistiq_project/presentation/view_model/user_vm.dart';
import 'package:wistiq_project/presentation/view_model/wistiq_class_vm.dart';
import 'package:wistiq_project/presentation/view/folder/widgets/wistiq_class_card.dart';
import 'package:wistiq_project/presentation/view/folder/widgets/folder_appbar.dart';

class FolderPage extends ConsumerStatefulWidget {
  const FolderPage({super.key});

  @override
  ConsumerState<FolderPage> createState() => _FolderPageState();
}

class _FolderPageState extends ConsumerState<FolderPage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final u = ref.read(userVMProvider).valueOrNull;
      if (u != null) {
        ref.read(classEnrollmentVMProvider.notifier).loadClassEnrollment(u.id);
      }
    });
  }

  Future<void> _refreshData() {
    final u = ref.read(userVMProvider).valueOrNull;
    if (u != null) {
      return ref
          .read(classEnrollmentVMProvider.notifier)
          .loadClassEnrollment(u.id);
    }
    return Future.value();
  }

  @override
  Widget build(BuildContext context) {
    final enrollState = ref.watch(classEnrollmentVMProvider);
    final wistiqClassVM = ref.read(wistiqClassVMProvider.notifier);

    return Scaffold(
      appBar: const FolderAppbar(),
      body: SafeArea(
        child: enrollState.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Error: $e'),
                const SizedBox(height: 8),
              ],
            ),
          ),
          data: (list) {
            if (list.isEmpty) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [const Text('ยังไม่มีการลงทะเบียน')],
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: _refreshData,
              child: ListView.builder(
                padding: EdgeInsets.all(10),
                itemCount: list.length,
                itemBuilder: (_, i) {
                  final classEnrollment = list[i];
                  final wtqClass = wistiqClassVM.loadWistiqClass(
                    classEnrollment.classId,
                  );
                  if (wtqClass == null) {
                    return ListTile(
                      title: Text('ไม่พบคลาส (ID: ${classEnrollment.classId})'),
                    );
                  }
                  return WistiqClassCard(
                    className: wtqClass.className,
                    cardCount: 20, //TODO: load actual card count
                    isFavorite: false, //TODO: load actual favorite status
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => WistiqClassPage(wtqClassId: wtqClass.id),
                        ),
                      );
                    },
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
