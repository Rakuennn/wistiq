import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/resources/assets/app_icon.dart';
import 'package:wistiq_project/resources/theme/app_sizes.dart';
import 'package:wistiq_project/src/core/utils/screen_util.dart';
import 'package:wistiq_project/src/core/widgets/slide_animation.dart';
import 'package:wistiq_project/src/presentation/collection/provider/collection_item/collection_item_notifier.dart';
import 'package:wistiq_project/src/presentation/collection/provider/collection_item/collection_item_state.dart';
import 'package:wistiq_project/src/routing/router.gr.dart';

class CollectionItem extends ConsumerWidget {
  final CollectionItemState collectionItemData;
  final String collectionId;
  const CollectionItem(
    this.collectionItemData, {
    super.key,
    required this.collectionId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SlidableItem(
      key: ValueKey(collectionItemData.deckId),
      maxSlide: 65.w,
      action: DeleteSlideAction(
        borderRadius: AppSizes.kRadius25,
        padding: AppSizes.kPaddAll4,
        onTap: () => {
          ref
              .read(collectionItemProvider(collectionId).notifier)
              .deleteCollectionItem(collectionItemData.deckId),
        },
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            context.router.push(DeckRoute(deckId: collectionItemData.deckId));
          },
          borderRadius: AppSizes.kRadius25,
          splashFactory: InkSplash.splashFactory,
          child: Ink(
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: AppSizes.kRadius25,
              border: Border.fromBorderSide(BorderSide(color: Colors.white)),
            ),
            height: 100.h,
            child: Row(
              children: [
                Expanded(
                  child: AppIcon.deckIcon.svg(width: 48.w, height: 48.h),
                ),
                AppSizes.kGapW24,
                Expanded(
                  flex: 3,
                  child: Padding(
                    padding: const EdgeInsets.only(
                      right: 16,
                      top: 16,
                      bottom: 16,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    collectionItemData.deckName,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleMedium,
                                  ),
                                  AppSizes.kGapH8,
                                  Text(
                                    "${collectionItemData.progress} / ${collectionItemData.totalCardCount} Cards",
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyMedium,
                                  ),
                                ],
                              ),
                            ),
                            AppSizes.kGapW12,
                            SizedBox(
                              width: 36.w,
                              child: Align(
                                alignment: Alignment.centerRight,
                                child: IconButton(
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                  style: IconButton.styleFrom(
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  onPressed: () => ref
                                      .read(
                                        collectionItemProvider(
                                          collectionId,
                                        ).notifier,
                                      )
                                      .toggleFavorite(
                                        collectionItemData.deckId,
                                      ),
                                  icon: collectionItemData.isFavorite
                                      ? AppIcon.starFilledIcon.svg(
                                          width: 24.w,
                                          height: 24.h,
                                        )
                                      : AppIcon.starIcon.svg(
                                          width: 24.w,
                                          height: 24.h,
                                        ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: LinearProgressIndicator(
                                  value: collectionItemData.percentage / 100.0,
                                  minHeight: 4,
                                  backgroundColor: Colors.grey[700],
                                  valueColor:
                                      const AlwaysStoppedAnimation<Color>(
                                        Colors.white,
                                      ),
                                ),
                              ),
                            ),
                            AppSizes.kGapW12,
                            SizedBox(
                              width: 36.w,
                              child: Align(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  "${collectionItemData.percentage}%",
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
