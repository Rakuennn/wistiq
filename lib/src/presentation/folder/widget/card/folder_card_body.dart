import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/resources/assets/app_icon.dart';
import 'package:wistiq_project/resources/theme/app_sizes.dart';
import 'package:wistiq_project/src/core/utils/screen_util.dart';
import 'package:flutter/cupertino.dart';
import 'package:wistiq_project/src/core/widgets/shimmer_loading.dart';
import 'package:wistiq_project/src/presentation/folder/provider/card/folder_card_notifier.dart';
import 'package:wistiq_project/src/presentation/folder/widget/card/folder_card_create_dialog.dart';
import 'package:wistiq_project/src/presentation/folder/widget/card/folder_card_item.dart';
import 'package:wistiq_project/src/presentation/folder/widget/folder_card_skeleton.dart';
import 'package:wistiq_project/src/presentation/folder/pages/folder_error_page.dart';

class FolderCardBody extends HookConsumerWidget {
  const FolderCardBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scrollController = useScrollController();
    final cardState = ref.watch(folderCardNotifierProvider);

    void animateToTop() {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          0,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    }

    ref.listen(folderCardNotifierProvider, (previous, next) {
      next.whenData((data) {
        if (data.shouldScrollToTop) {
          animateToTop();
          ref.read(folderCardNotifierProvider.notifier).resetScrollToTop();
        }
      });
    });

    useEffect(() {
      void onScroll() {
        if (scrollController.position.pixels >=
            scrollController.position.maxScrollExtent * 0.8) {
          ref.read(folderCardNotifierProvider.notifier).loadMore();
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
                  ref.read(folderCardNotifierProvider.notifier).refresh();
              final delayFuture = Future.delayed(const Duration(milliseconds: 600));
              await Future.wait([refreshFuture, delayFuture]);
            },
          ),
          cardState.when(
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
                  ref.read(folderCardNotifierProvider.notifier).refresh(),
            ),
          ),
          data: (data) {
            return data.cards.isEmpty
                ? SliverFillRemaining(
                    hasScrollBody: false,
                    child: SizedBox(
                        height: ScreenUtil.screenHeight * 0.7,
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AppIcon.cardIcon.svg(width: 64.w, height: 64.h),
                              AppSizes.kGapH16,
                              Text(
                                'card.no_card_found'.tr(),
                                style: Theme.of(context).textTheme.bodyLarge,
                                textAlign: TextAlign.center,
                              ),
                              AppSizes.kGapH16,
                              FilledButton(
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) =>
                                        const FolderCardCreateDialog(),
                                  );
                                },
                                child: Text(
                                  'card.create_card'.tr(),
                                  style: TextStyle(color: Colors.black),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                : SliverList.builder(
                    itemCount: data.cards.length + (data.hasMore ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index == data.cards.length) {
                        return Padding(
                          padding: AppSizes.kPaddAll16,
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        );
                      }
                      final card = data.cards[index];
                      return Padding(
                        padding: AppSizes.kPaddV4,
                        child: FolderCardItem(cardState: card),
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
