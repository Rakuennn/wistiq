import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/resources/theme/app_sizes.dart';
import 'package:flutter/cupertino.dart';
import 'package:wistiq_project/src/presentation/collection/provider/collection_added_deck/collection_added_deck_notifier.dart';
import 'package:wistiq_project/src/presentation/collection/widget/collection_added_deck_widget/collection_added_deck_item.dart';

class CollectionAddedDeckBody extends HookConsumerWidget {
  final String collectionId;
  const CollectionAddedDeckBody({super.key, required this.collectionId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final collectionAddedDeckState = ref.watch(
      collectionAddedDeckProvider(collectionId),
    );
    final scrollController = useScrollController();

    useEffect(() {
      void onScroll() {
        if (scrollController.position.pixels >=
            scrollController.position.maxScrollExtent * 0.8) {
          ref
              .read(collectionAddedDeckProvider(collectionId).notifier)
              .loadMore();
        }
      }

      scrollController.addListener(onScroll);
      return () => scrollController.removeListener(onScroll);
    }, [scrollController]);

    return CustomScrollView(
      controller: scrollController,
      physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
      slivers: [
        CupertinoSliverRefreshControl(
          onRefresh: () async {
            final refreshFuture = ref
                .read(collectionAddedDeckProvider(collectionId).notifier)
                .refresh();
            final delayFuture = Future.delayed(const Duration(milliseconds: 600));
            await Future.wait([refreshFuture, delayFuture]);
          },
        ),
        collectionAddedDeckState.when(
          loading: () => const SliverFillRemaining(child: Center(child: CircularProgressIndicator())),
          error: (error, stack) => SliverFillRemaining(child: Center(child: Text("Error: $error"))),
          data: (data) {
            return SliverList.builder(
              itemCount: data.items.length + (data.hasMore ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == data.items.length) {
                  return Padding(
                    padding: AppSizes.kPaddAll16,
                    child: const Center(child: CircularProgressIndicator()),
                  );
                }
                final item = data.items[index];
                return Padding(
                  padding: AppSizes.kPaddV4,
                  child: CollectionAddedDeckItem(
                    collectionId: collectionId,
                    collectionAddedDeck: item,
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }
}
