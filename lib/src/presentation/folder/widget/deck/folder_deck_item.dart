import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/resources/assets/app_icon.dart';
import 'package:wistiq_project/resources/theme/app_sizes.dart';
import 'package:wistiq_project/src/core/utils/screen_util.dart';
import 'package:wistiq_project/src/core/widgets/slide_animation.dart';
import 'package:wistiq_project/src/presentation/folder/provider/deck/folder_deck_notifier.dart';
import 'package:wistiq_project/src/presentation/folder/provider/deck/folder_deck_state.dart';

class FolderDeckItem extends ConsumerWidget {
  const FolderDeckItem({super.key, required this.deckState});

  final FolderDeckState deckState;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SlidableItem(
      key: ValueKey(deckState.id),
      maxSlide: 65.w,
      action: DeleteSlideAction(
        borderRadius: AppSizes.kRadius25,
        padding: AppSizes.kPaddAll4,
        onTap: () => ref
            .read(folderDeckNotifierProvider.notifier)
            .deleteDeck(deckState.id),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {}, //TODO implement navigate to deck page
          borderRadius: AppSizes.kRadius25,
          splashFactory: InkSplash.splashFactory,
          child: Ink(
            height: 80.h,
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: AppSizes.kRadius25,
              border: Border.fromBorderSide(BorderSide(color: Colors.white)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: AppIcon.deckIcon.svg(width: 40.w, height: 40.h),
                ),
                AppSizes.kGapW16,
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Text(
                        deckState.name,
                        style: Theme.of(context).textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        'deck.cards_count'.tr(
                          namedArgs: {'count': deckState.cardCount},
                        ),
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                Center(
                  child: deckState.isFavorite
                      ? IconButton(
                          icon: AppIcon.starFilledIcon.svg(),
                          onPressed: () => ref
                              .read(folderDeckNotifierProvider.notifier)
                              .toggleFavorite(deckState.id),
                        )
                      : IconButton(
                          icon: AppIcon.starIcon.svg(),
                          onPressed: () => ref
                              .read(folderDeckNotifierProvider.notifier)
                              .toggleFavorite(deckState.id),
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
