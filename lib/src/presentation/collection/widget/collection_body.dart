import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/resources/assets/app_icon.dart';
import 'package:wistiq_project/resources/theme/app_sizes.dart';
import 'package:wistiq_project/src/core/utils/screen_util.dart';
import 'package:flutter/cupertino.dart';
import 'package:wistiq_project/src/core/widgets/dashed_border.dart';
import 'package:wistiq_project/src/presentation/collection/page/collection_error_page.dart';
import 'package:wistiq_project/src/presentation/collection/provider/collection/collection_notifier.dart';
import 'package:wistiq_project/src/presentation/collection/provider/collection_item/collection_item_notifier.dart';
import 'package:wistiq_project/src/presentation/collection/widget/collection_item.dart';
import 'package:wistiq_project/src/presentation/collection/widget/collection_status_card.dart';
import 'package:wistiq_project/src/presentation/collection/widget/skeleton/collection_body_header_skeleton.dart';
import 'package:wistiq_project/src/presentation/collection/widget/skeleton/collection_item_skeleton.dart';
import 'package:wistiq_project/src/presentation/collection/widget/skeleton/collection_status_skeleton.dart';
import 'package:wistiq_project/src/routing/router.gr.dart';

class CollectionBody extends HookConsumerWidget {
  final String collectionId;

  const CollectionBody({super.key, required this.collectionId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scrollController = useScrollController();
    final collectionProviderState = ref.watch(collectionProvider(collectionId));
    final collectionItemProviderState = ref.watch(
      collectionItemProvider(collectionId),
    );

    useEffect(() {
      void onScroll() {
        if (scrollController.position.pixels >=
            scrollController.position.maxScrollExtent * 0.8) {
          ref.read(collectionItemProvider(collectionId).notifier).loadMore();
        }
      }

      scrollController.addListener(onScroll);
      return () => scrollController.removeListener(onScroll);
    }, [scrollController]);

    return CustomScrollView(
      controller: scrollController,
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      slivers: [
        CupertinoSliverRefreshControl(
          onRefresh: () async {
            ref.invalidate(collectionProvider(collectionId));
            final refreshFuture = ref
                .read(collectionItemProvider(collectionId).notifier)
                .refresh();
            final delayFuture = Future.delayed(const Duration(milliseconds: 600));
            await Future.wait([refreshFuture, delayFuture]);
          },
        ),
        ...collectionProviderState.when(
          loading: () => [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  const CollectionBodyHeaderSkeleton(),
                  AppSizes.kGapH16,
                  Row(
                    children: [
                      const Expanded(child: CollectionStatusSkeleton()),
                      AppSizes.kGapW8,
                      Expanded(child: CollectionStatusSkeleton()),
                      AppSizes.kGapW8,
                      Expanded(child: CollectionStatusSkeleton()),
                    ],
                  ),
                ],
              ),
            ),
          ],
          error: (error, stackTrace) => [
            SliverToBoxAdapter(
              child: CollectionErrorPage(
                error: error.toString(),
                onRetry: () => ref.invalidate(collectionProvider(collectionId)),
              ),
            ),
          ],
          data: (collectionData) => [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: AppIcon.collectionIcon.svg(
                          width: 64.w,
                          height: 64.h,
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              collectionData.name,
                              style: Theme.of(context).textTheme.titleLarge,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              collectionData.author,
                              style: Theme.of(context).textTheme.bodyLarge,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        padding: EdgeInsets.zero,
                        onPressed: () => ref
                            .read(collectionProvider(collectionId).notifier)
                            .toggleFavorite(),
                        icon: collectionData.isFavorite
                            ? AppIcon.starFilledIcon.svg(
                                width: 24.w,
                                height: 24.h,
                              )
                            : AppIcon.starIcon.svg(width: 24.w, height: 24.h),
                      ),
                    ],
                  ),
                  AppSizes.kGapH24,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: CollectionStatusCard(
                          value: collectionData.newCount,
                          title: "New",
                          color: Colors.white,
                        ),
                      ),
                      AppSizes.kGapW8,
                      Expanded(
                        child: CollectionStatusCard(
                          value: collectionData.learnedCount,
                          title: "Learned",
                          color: const Color.fromARGB(197, 255, 247, 135),
                        ),
                      ),
                      AppSizes.kGapW8,
                      Expanded(
                        child: CollectionStatusCard(
                          value: collectionData.masteredCount,
                          title: "Mastered",
                          color: const Color.fromARGB(255, 132, 255, 138),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        ...collectionItemProviderState.when(
          error: (error, stackTrace) => [
            SliverToBoxAdapter(
              child: CollectionErrorPage(
                error: error.toString(),
                onRetry: () =>
                    ref.invalidate(collectionItemProvider(collectionId)),
              ),
            ),
          ],
          loading: () => [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  const CollectionItemSkeleton(),
                  CollectionItemSkeleton(),
                  CollectionItemSkeleton(),
                ],
              ),
            ),
          ],
          data: (data) => [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  AppSizes.kGapH24,
                  GestureDetector(
                    onTap: () {
                      context.router.push(
                        CollectionAddedDecksRoute(collectionId: collectionId),
                      );
                    },
                    child: Container(
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(25)),
                      ),
                      height: 100.h,
                      child: const DashedBorder(
                        dashArray: [8, 4],
                        child: Center(child: Icon(Icons.add)),
                      ),
                    ),
                  ),
                  AppSizes.kGapH16,
                ],
              ),
            ),
            SliverList.builder(
              itemCount: data.items.length + (data.isLoadingMore ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == data.items.length) {
                  return Padding(
                    padding: AppSizes.kPaddAll16,
                    child: const Center(child: CircularProgressIndicator()),
                  );
                }
                return Padding(
                  padding: AppSizes.kPaddV4,
                  child: CollectionItem(
                    data.items[index],
                    collectionId: collectionId,
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
  }
}
