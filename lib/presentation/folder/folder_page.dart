import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/presentation/folder/view_model/folder_page_vm.dart';
import 'package:wistiq_project/presentation/wistiq_class/wistiq_class_page.dart';
import 'package:wistiq_project/presentation/folder/widgets/wistiq_class_card.dart';
import 'package:wistiq_project/presentation/folder/widgets/folder_appbar.dart';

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
      _refreshData();
    });
  }

  Future<void> _refreshData() {
    return ref.refresh(folderPageProvider.future);
  }

  @override
  Widget build(BuildContext context) {
    final folderState = ref.watch(folderPageProvider);

    return Scaffold(
      appBar: const FolderAppbar(),
      body: SafeArea(
        child: folderState.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, st) => Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Error occur when fetch data:', style: TextStyle(color: Colors.red)),
                  const SizedBox(height: 8),
                  Text(e.toString()),
                  const SizedBox(height: 16),
                  ElevatedButton(onPressed: _refreshData, child: const Text('Try again')),
                ],
              ),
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
                  final folderItem = list[i];
                  return WistiqClassCard(
                    classId: folderItem.wtqClassId,
                    className: folderItem.wtqClassName,
                    cardCount: folderItem.cardCount,
                    isFavorite: folderItem.isFavorite,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => WistiqClassPage(wtqClassId: folderItem.wtqClassId),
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
