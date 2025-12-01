import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/presentation/state_controller/folder/folder_page_controller.dart';
import 'package:wistiq_project/presentation/view/wistiq_class/wistiq_class_page.dart';
import 'package:wistiq_project/presentation/view/folder/widgets/wistiq_class_card.dart';

class FolderAllPage extends ConsumerStatefulWidget {
  const FolderAllPage({super.key});

  @override
  ConsumerState<FolderAllPage> createState() => _FolderAllPageState();
}

class _FolderAllPageState extends ConsumerState<FolderAllPage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _refreshData();
    });
  }

  Future<void> _refreshData() {
    return ref.refresh(folderPageControllerProvider.future);
  }

  @override
  Widget build(BuildContext context) {
    final folderState = ref.watch(folderPageControllerProvider);

    return folderState.when(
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
    );
  }
}
