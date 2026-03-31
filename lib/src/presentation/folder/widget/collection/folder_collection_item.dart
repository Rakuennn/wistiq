import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/resources/assets/app_icon.dart';
import 'package:wistiq_project/resources/theme/app_sizes.dart';
import 'package:wistiq_project/src/core/utils/screen_util.dart';
import 'package:wistiq_project/src/core/widgets/slide_animation.dart';
import 'package:wistiq_project/src/presentation/folder/provider/collection/folder_collection_notifier.dart';
import 'package:wistiq_project/src/presentation/folder/provider/collection/folder_collection_state.dart';
import 'package:wistiq_project/src/routing/router.gr.dart';

class FolderCollectionItem extends ConsumerWidget {
  final FolderCollectionState collection;

  const FolderCollectionItem({super.key, required this.collection});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SlidableItem(
      key: ValueKey(collection.id),
      maxSlide: 65.w,
      action: DeleteSlideAction(
        borderRadius: AppSizes.kRadius25,
        padding: AppSizes.kPaddAll4,
        onTap: () => ref
            .read(folderCollectionProvider.notifier)
            .deleteCollection(collection.id),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            context.router.push(CollectionRoute(collectionId: collection.id));
          },
          borderRadius: AppSizes.kRadius25,
          splashFactory: InkSplash.splashFactory,
          child: Ink(
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: AppSizes.kRadius25,
              border: Border.fromBorderSide(BorderSide(color: Colors.white)),
            ),
            height: 80.h,
            child: Row(
              children: [
                Expanded(
                  child: AppIcon.collectionIcon.svg(width: 40.w, height: 40.h),
                ),
                AppSizes.kGapW16,
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Text(
                        collection.name,
                        style: Theme.of(context).textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Column(
                        children: [
                          Text(
                            'collection.decks_count'.tr(
                              namedArgs: {'count': collection.deckCount},
                            ),
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          Text(
                            'collection.cards_count'.tr(
                              namedArgs: {'count': collection.cardCount},
                            ),
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Center(
                  child: collection.isFavorite
                      ? IconButton(
                          icon: AppIcon.starFilledIcon.svg(),
                          onPressed: () => ref
                              .read(folderCollectionProvider.notifier)
                              .toggleFavorite(collection.id),
                        )
                      : IconButton(
                          icon: AppIcon.starIcon.svg(),
                          onPressed: () => ref
                              .read(folderCollectionProvider.notifier)
                              .toggleFavorite(collection.id),
                        ),
                ),
                AppSizes.kGapW8,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
