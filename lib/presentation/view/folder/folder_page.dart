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
      final u = ref.read(UserVMProvider).valueOrNull;
      if (u != null) {
        ref.read(classEnrollmentVMProvider.notifier).loadClassEnrollment(u.key);
      }
    });
  }

  Future<void> _refreshData() {
    final u = ref.read(UserVMProvider).valueOrNull;
    if (u != null) {
      return ref
          .read(classEnrollmentVMProvider.notifier)
          .loadClassEnrollment(u.key);
    }
    return Future.value();
  }

  @override
  Widget build(BuildContext context) {
    final userState = ref.watch(UserVMProvider);
    final enrollState = ref.watch(classEnrollmentVMProvider);
    final wistiqClassVM = ref.watch(wistiqClassVMProvider.notifier);

    return Scaffold(
      appBar: const FolderAppbar(),
      body: SafeArea(
        child: userState.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('โหลดผู้ใช้ล้มเหลว: $e')),
          data: (user) {
            final userKey = user.key;
            if (userKey == null) {
              return const Center(child: Text('ไม่พบผู้ใช้'));
            }
            return enrollState.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Error: $e'),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () => ref
                          .read(classEnrollmentVMProvider.notifier)
                          .loadClassEnrollment(userKey),
                      child: const Text('ลองใหม่'),
                    ),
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
                          title: Text(
                            'ไม่พบคลาส (ID: ${classEnrollment.classId})',
                          ),
                        );
                      }
                      return WistiqClassCard(
                        className: wtqClass.className,
                        cardCount: 20,//TODO: load actual card count
                        isFavorite: false, //TODO: load actual favorite status
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute<void>(
                              builder: (_) => WistiqClassPage(wtqClass: wtqClass),
                            ),
                          );
                        },
                      );
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
