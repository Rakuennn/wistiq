import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/resources/assets/app_icon.dart';
import 'package:wistiq_project/resources/theme/app_sizes.dart';
import 'package:wistiq_project/src/core/utils/screen_util.dart';
import 'package:flutter/cupertino.dart';
import 'package:wistiq_project/src/core/widgets/shimmer_loading.dart';
import 'package:wistiq_project/src/presentation/folder/provider/deck/folder_deck_notifier.dart';
import 'package:wistiq_project/src/presentation/folder/widget/deck/folder_deck_create_dialog.dart';
import 'package:wistiq_project/src/presentation/folder/widget/deck/folder_deck_item.dart';
import 'package:wistiq_project/src/presentation/folder/widget/folder_card_skeleton.dart';
import 'package:wistiq_project/src/presentation/folder/pages/folder_error_page.dart';

class FolderDeckBody extends HookConsumerWidget {
  const FolderDeckBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scrollController = useScrollController();
    final folderDeckState = ref.watch(folderDeckNotifierProvider);

    void animateToTop() {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          0,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    }

    ref.listen(folderDeckNotifierProvider, (previous, next) {
      next.whenData((data) {
        if (data.shouldScrollToTop) {
          animateToTop();
          ref.read(folderDeckNotifierProvider.notifier).resetScrollToTop();
        }
      });
    });

    useEffect(() {
      void onScroll() {
        if (scrollController.position.pixels >=
            scrollController.position.maxScrollExtent * 0.8) {
          ref.read(folderDeckNotifierProvider.notifier).loadMore();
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
                  ref.read(folderDeckNotifierProvider.notifier).refresh();
              final delayFuture = Future.delayed(const Duration(milliseconds: 600));
              await Future.wait([refreshFuture, delayFuture]);
            },
          ),
          folderDeckState.when(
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
                  ref.read(folderDeckNotifierProvider.notifier).refresh(),
            ),
          ),
          data: (data) {
            return data.decks.isEmpty
                ? SliverFillRemaining(
                    hasScrollBody: false,
                    child: SizedBox(
                        height: ScreenUtil.screenHeight * 0.7,
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AppIcon.deckIcon.svg(width: 64.w, height: 64.h),
                              AppSizes.kGapH16,
                              Text(
                                'deck.no_deck_found'.tr(),
                                style: Theme.of(context).textTheme.bodyLarge,
                                textAlign: TextAlign.center,
                              ),
                              AppSizes.kGapH16,
                              FilledButton(
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) =>
                                        const FolderDeckCreateDialog(),
                                  );
                                },
                                child: Text(
                                  'deck.create_deck'.tr(),
                                  style: TextStyle(color: Colors.black),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                : SliverList.builder(
                    itemCount: data.decks.length + (data.hasMore ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index == data.decks.length) {
                        return Padding(
                          padding: AppSizes.kPaddAll16,
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        );
                      }
                      final deck = data.decks[index];
                      return Padding(
                        padding: AppSizes.kPaddV4,
                        child: FolderDeckItem(deckState: deck),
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
