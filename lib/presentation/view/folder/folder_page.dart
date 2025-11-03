import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/presentation/view/class/class_page.dart';
import 'package:wistiq_project/presentation/view_model/class_enrollment_view_model.dart';
import 'package:wistiq_project/presentation/view_model/user_view_model.dart';
import 'package:wistiq_project/presentation/widgets/wistiq_class_card.dart';
import 'package:wistiq_project/presentation/widgets/folder_appbar.dart';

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
      final u = ref.read(userViewModelProvider).valueOrNull;
      final id = u?.id;
      if (id != null) {
        ref.read(classEnrollmentVMProvider.notifier).loadClassEnrollment(id);
      }
    });

    ref.listen(userViewModelProvider, (prev, next) {
      next.whenOrNull(
        data: (u) {
          final id = u.id;
          if (id != null) {
            ref.read(classEnrollmentVMProvider.notifier).loadClassEnrollment(id);
          }
        },
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final userState = ref.watch(userViewModelProvider);
    final enrollState = ref.watch(classEnrollmentVMProvider);

    return Scaffold(
      appBar: const FolderAppbar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: userState.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('โหลดผู้ใช้ล้มเหลว: $e')),
            data: (user) {
              final userId = user.id;
              if (userId == null) {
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
                            .loadClassEnrollment(userId),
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
                        children: [
                          const Text('ยังไม่มีการลงทะเบียน'),
                          const SizedBox(height: 8),
                          OutlinedButton(
                            onPressed: () => ref
                                .read(classEnrollmentVMProvider.notifier)
                                .loadClassEnrollment(userId),
                            child: const Text('รีเฟรช'),
                          ),
                        ],
                      ),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () => ref
                        .read(classEnrollmentVMProvider.notifier)
                        .loadClassEnrollment(userId),
                    child: ListView.separated(
                      itemCount: list.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (_, i) {
                        // final ce = list[i];
                        return WistiqClassCard(
                          title: "Test Class",
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute<void>(
                                builder: (_) => ClassPage(),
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
      ),
    );
  }
}
