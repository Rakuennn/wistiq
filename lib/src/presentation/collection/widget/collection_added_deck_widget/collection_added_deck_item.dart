import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/resources/assets/app_icon.dart';
import 'package:wistiq_project/resources/theme/app_sizes.dart';
import 'package:wistiq_project/src/core/utils/screen_util.dart';
import 'package:wistiq_project/src/core/widgets/error_dialog.dart';
import 'package:wistiq_project/src/presentation/collection/provider/collection_added_deck/collection_added_deck_notifier.dart';
import 'package:wistiq_project/src/presentation/collection/provider/collection_added_deck/collection_added_deck_state.dart';

class CollectionAddedDeckItem extends HookConsumerWidget {
  final String collectionId;
  final CollectionAddedDeckState collectionAddedDeck;

  const CollectionAddedDeckItem({
    super.key,
    required this.collectionId,
    required this.collectionAddedDeck,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () async {
          final notifier = ref.read(
            collectionAddedDeckProvider(collectionId).notifier,
          );

          final result = collectionAddedDeck.isAdded
              ? await notifier.removeDeck(collectionAddedDeck.deckId)
              : await notifier.addDeck(collectionAddedDeck.deckId);

          if (!context.mounted) return;

          result.when(
            success: (_) {},
            failure: (error) => ErrorDialog.showFailure(context, error),
          );
        },
        borderRadius: AppSizes.kRadius25,
        splashFactory: InkSplash.splashFactory,
        child: Ink(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: AppSizes.kRadius25,
            border: Border.fromBorderSide(BorderSide(color: Colors.white)),
          ),
          padding: AppSizes.kPaddAll16,
          child: Row(
            children: [
              AppIcon.deckIcon.svg(width: 32.w, height: 32.h),
              AppSizes.kGapW16,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            collectionAddedDeck.deckName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        if (collectionAddedDeck.isFavorite) ...[
                          AppSizes.kGapW4,
                          AppIcon.starFilledIcon.svg(width: 16.w, height: 16.h),
                        ],
                      ],
                    ),
                    Text(
                      collectionAddedDeck.ownerName,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              AppSizes.kGapW16,
              Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'collection.cards_count'.tr(
                      namedArgs: {
                        'count': collectionAddedDeck.totalCardCount.toString(),
                      },
                    ),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  AppSizes.kGapW8,
                  Icon(
                    collectionAddedDeck.isAdded
                        ? Icons.check_circle
                        : Icons.add_circle_outline,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
