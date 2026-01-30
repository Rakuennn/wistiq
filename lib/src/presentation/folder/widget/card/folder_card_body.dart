import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/resources/localization/app_labels.dart';
import 'package:wistiq_project/resources/localization/card_labels.dart';
import 'package:wistiq_project/resources/theme/app_sizes.dart';
import 'package:wistiq_project/src/core/utils/screen_util.dart';
import 'package:wistiq_project/src/core/widgets/custom_pull_to_refresh.dart';
import 'package:wistiq_project/src/core/widgets/shimmer_loading.dart';
import 'package:wistiq_project/src/presentation/folder/provider/card/folder_card_notifier.dart';
import 'package:wistiq_project/src/presentation/folder/widget/card/folder_card_create_dialog.dart';
import 'package:wistiq_project/src/presentation/folder/widget/card/folder_card_item.dart';
import 'package:wistiq_project/src/presentation/folder/widget/folder_card_skeleton.dart';

class FolderCardBody extends HookConsumerWidget {
  const FolderCardBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scrollController = useScrollController();
    final cardState = ref.watch(folderCardNotifierProvider);

    void animateToTop() {
      if (scrollController.hasClients) {
        scrollController.animateTo(0, duration: Duration(milliseconds: 300), curve: Curves.easeOut);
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
        if (scrollController.position.pixels >= scrollController.position.maxScrollExtent * 0.8) {
          ref.read(folderCardNotifierProvider.notifier).loadMore();
        }
      }

      scrollController.addListener(onScroll);
      return () => scrollController.removeListener(onScroll);
    }, [scrollController]);

    return Padding(
      padding: AppSizes.kPaddAll24,
      child: CustomPullToRefresh(
        onRefresh: () => ref.read(folderCardNotifierProvider.notifier).refresh(),
        onAnimationComplete: () {
          animateToTop();
        },
        child: cardState.when(
          loading: () => Padding(
            padding: AppSizes.kPaddAll8,
            child: Column(
              children: [
                ShimmerLoading(child: FolderCardSkeleton()),
                ShimmerLoading(child: FolderCardSkeleton()),
                ShimmerLoading(child: FolderCardSkeleton()),
              ],
            ),
          ),
          error: (error, stack) => ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              SizedBox(
                height: ScreenUtil.screenHeight * 0.7,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppLabels.error(error),
                      style: Theme.of(context).textTheme.bodyLarge,
                      textAlign: TextAlign.center,
                    ),
                    AppSizes.kGapH16,
                    FilledButton(
                      onPressed: () {
                        ref.read(folderCardNotifierProvider.notifier).refresh();
                      },
                      child: Text(AppLabels.retry, style: TextStyle(color: Colors.black)),
                    ),
                  ],
                ),
              ),
            ],
          ),
          data: (data) {
            return data.cards.isEmpty
                ? ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: [
                      SizedBox(
                        height: ScreenUtil.screenHeight * 0.7,
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.credit_card,
                                size: 64.sp,
                                color: Theme.of(context).colorScheme.outline,
                              ),
                              AppSizes.kGapH16,
                              Text(
                                CardLabels.noCardFound,
                                style: Theme.of(context).textTheme.bodyLarge,
                                textAlign: TextAlign.center,
                              ),
                              AppSizes.kGapH16,
                              FilledButton(
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) => const FolderCardCreateDialog(),
                                  );
                                },
                                child: Text(
                                  CardLabels.createCard,
                                  style: TextStyle(color: Colors.black),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  )
                : ListView.builder(
                    controller: scrollController,
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: data.cards.length + (data.hasMore ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index == data.cards.length) {
                        return Padding(
                          padding: AppSizes.kPaddAll16,
                          child: const Center(child: CircularProgressIndicator()),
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
      ),
    );
  }
}
