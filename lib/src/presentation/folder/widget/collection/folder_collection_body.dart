import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/resources/assets/app_icon.dart';
import 'package:wistiq_project/resources/theme/app_sizes.dart';
import 'package:wistiq_project/src/core/utils/screen_util.dart';
import 'package:flutter/cupertino.dart';
import 'package:wistiq_project/src/core/widgets/shimmer_loading.dart';
import 'package:wistiq_project/src/presentation/folder/provider/collection/folder_collection_notifier.dart';
import 'package:wistiq_project/src/presentation/folder/widget/collection/folder_collection_create_dialog.dart';
import 'package:wistiq_project/src/presentation/folder/widget/folder_card_skeleton.dart';
import 'package:wistiq_project/src/presentation/folder/widget/collection/folder_collection_item.dart';
import 'package:wistiq_project/src/presentation/folder/pages/folder_error_page.dart';

class FolderCollectionBody extends HookConsumerWidget {
  const FolderCollectionBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scrollController = useScrollController();
    final folderCollectionState = ref.watch(folderCollectionProvider);

    void animateToTop() {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          0,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    }

    ref.listen(folderCollectionProvider, (previous, next) {
      next.whenData((data) {
        if (data.shouldScrollToTop) {
          animateToTop();
          ref.read(folderCollectionProvider.notifier).resetScrollToTop();
        }
      });
    });

    useEffect(() {
      void onScroll() {
        if (scrollController.position.pixels >=
            scrollController.position.maxScrollExtent * 0.8) {
          ref.read(folderCollectionProvider.notifier).loadMore();
        }
      }

      scrollController.addListener(onScroll);
      return () => scrollController.removeListener(onScroll);
    }, [scrollController]);

    return Padding(
      padding: AppSizes.folderScreenPadding,
      child: CustomScrollView(
        controller: scrollController,
        physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
        slivers: [
          CupertinoSliverRefreshControl(
            onRefresh: () async {
              final refreshFuture =
                  ref.read(folderCollectionProvider.notifier).refresh();
              final delayFuture = Future.delayed(const Duration(milliseconds: 600));
              await Future.wait([refreshFuture, delayFuture]);
            },
          ),
          folderCollectionState.when(
          loading: () => SliverToBoxAdapter(
            child: Padding(
              padding: AppSizes.kPaddAll8,
              child: Column(
                children: [
                  ShimmerLoading(child: FolderCardSkeleton()),
                  ShimmerLoading(child: FolderCardSkeleton()),
                  ShimmerLoading(child: FolderCardSkeleton()),
                ],
              ),
            ),
          ),
          error: (error, stackTrace) => SliverToBoxAdapter(
            child: FolderErrorPage(
              error: error.toString(),
              onRetry: () =>
                  ref.read(folderCollectionProvider.notifier).refresh(),
            ),
          ),
          data: (data) {
            return data.collections.isEmpty
                ? SliverFillRemaining(
                    hasScrollBody: false,
                    child: SizedBox(
                        height: ScreenUtil.screenHeight * 0.7,
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AppIcon.collectionIcon.svg(
                                width: 64.w,
                                height: 64.h,
                              ),
                              AppSizes.kGapH16,
                              Text(
                                'collection.no_collection_found'.tr(),
                                style: Theme.of(context).textTheme.bodyLarge,
                                textAlign: TextAlign.center,
                              ),
                              AppSizes.kGapH16,
                              FilledButton(
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) =>
                                        const FolderCollectionCreateDialog(),
                                  );
                                },
                                child: Text(
                                  'collection.create_collection'.tr(),
                                  style: TextStyle(color: Colors.black),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                : SliverList.builder(
                    itemCount: data.collections.length + (data.hasMore ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index == data.collections.length) {
                        return Padding(
                          padding: AppSizes.kPaddAll16,
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        );
                      }
                      final collection = data.collections[index];
                      return Padding(
                        padding: AppSizes.kPaddV4,
                        child: FolderCollectionItem(collection: collection),
                      );
                    },
                  );
          },
        ),
        ],
      ),
    );
  }
}
