import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/resources/theme/app_sizes.dart';
import 'package:wistiq_project/src/core/utils/screen_util.dart';
import 'package:wistiq_project/src/core/widgets/slide_animation.dart';
import 'package:wistiq_project/src/presentation/folder/provider/card/folder_card_notifier.dart';
import 'package:wistiq_project/src/presentation/folder/provider/card/folder_card_state.dart';

class FolderCardItem extends ConsumerWidget {
  const FolderCardItem({super.key, required this.cardState});

  final FolderCardState cardState;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SlidableItem(
      key: ValueKey(cardState.id),
      maxSlide: 65.w,
      action: DeleteSlideAction(
        borderRadius: AppSizes.kRadius25,
        padding: AppSizes.kPaddAll4,
        onTap: () => ref
            .read(folderCardNotifierProvider.notifier)
            .deleteCard(cardState.id),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {}, //TODO implement navigate to card page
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
                AppSizes.kGapW16,
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Text(
                        cardState.front,
                        style: Theme.of(context).textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        cardState.back,
                        style: Theme.of(context).textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Center(
                  child: cardState.isFavorite
                      ? IconButton(
                          icon: Icon(Icons.star),
                          onPressed: () => ref
                              .read(folderCardNotifierProvider.notifier)
                              .toggleFavorite(cardState.id),
                        )
                      : IconButton(
                          icon: Icon(Icons.star_border),
                          onPressed: () => ref
                              .read(folderCardNotifierProvider.notifier)
                              .toggleFavorite(cardState.id),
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
