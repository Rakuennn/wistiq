import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/widgets/shimmer_loading.dart';
import 'package:wistiq_project/src/presentation/state_controller/folder/folder_controller.dart';
import 'package:wistiq_project/src/presentation/view/folder/widgets/wistiq_class_card_skeleton.dart';
import 'package:wistiq_project/src/presentation/view/wistiq_class/wistiq_class_page.dart';
import 'package:wistiq_project/src/presentation/view/folder/widgets/wistiq_class_card.dart';

class FolderListView extends ConsumerStatefulWidget {
  const FolderListView({super.key, this.onlyFavorites = false});

  final bool onlyFavorites;

  @override
  ConsumerState<FolderListView> createState() => _FolderListViewState();
}

class _FolderListViewState extends ConsumerState<FolderListView> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _refreshData();
    });
  }

  Future<void> _refreshData() {
    return ref.refresh(folderControllerProvider.future);
  }

  @override
  Widget build(BuildContext context) {
    final folderState = ref.watch(folderControllerProvider);

    return folderState.when(
      loading: () => Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            ShimmerLoading(child: const WistiqClassCardSkeleton()),
            ShimmerLoading(child: const WistiqClassCardSkeleton()),
            ShimmerLoading(child: const WistiqClassCardSkeleton()),
          ],
        ),
      ),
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
        final displayList = widget.onlyFavorites
            ? list.where((element) => element.isFavorite).toList()
            : list;

        if (displayList.isEmpty) {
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
            padding: const EdgeInsets.all(10),
            itemCount: displayList.length,
            itemBuilder: (_, i) {
              final folderItem = displayList[i];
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
