import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/resources/theme/app_sizes.dart';
import 'package:wistiq_project/src/presentation/collection/provider/collection_added_deck/collection_added_deck_notifier.dart';
import 'package:wistiq_project/src/presentation/collection/widget/collection_added_deck_widget/collection_added_deck_body.dart';
import 'package:wistiq_project/src/presentation/collection/widget/collection_create_dialog.dart';
import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'dart:async';

@RoutePage()
class CollectionAddedDecksPage extends HookConsumerWidget {
  final String collectionId;

  const CollectionAddedDecksPage({super.key, required this.collectionId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchController = useTextEditingController();
    final searchFocusNode = useFocusNode();
    useListenable(searchFocusNode);
    useListenable(searchController);

    final debouncerTimer = useRef<Timer?>(null);

    useEffect(() {
      void listener() {
        if (debouncerTimer.value?.isActive ?? false) {
          debouncerTimer.value?.cancel();
        }
        debouncerTimer.value = Timer(const Duration(milliseconds: 500), () {
          ref
              .read(collectionAddedDeckProvider(collectionId).notifier)
              .refresh(searchQuery: searchController.text);
        });
      }

      searchController.addListener(listener);
      return () => searchController.removeListener(listener);
    }, [searchController]);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Text('deck.add_decks'.tr()),
        actions: [
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) =>
                    CollectionCreateDialog(collectionId: collectionId),
              );
            },
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: AppSizes.collectionScreenPadding,
          child: CollectionAddedDeckBody(collectionId: collectionId),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            bottom: searchFocusNode.hasFocus
                ? MediaQuery.of(context).viewInsets.bottom + 16
                : 16,
            left: 16,
            right: 16,
            top: 8,
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  focusNode: searchFocusNode,
                  controller: searchController,
                  style: TextStyle(
                    color: Theme.of(context).textTheme.bodyMedium?.color,
                  ),
                  decoration: InputDecoration(
                    hintText: 'deck.search_deck_here'.tr(),
                    hintStyle: TextStyle(color: Theme.of(context).hintColor),
                    prefixIcon: Icon(
                      Icons.search,
                      color: Theme.of(context).iconTheme.color,
                    ),
                    suffixIcon: searchController.text.isNotEmpty
                        ? IconButton(
                            icon: Icon(
                              Icons.cancel,
                              color: Theme.of(context).hintColor,
                            ),
                            onPressed: () {
                              searchController.clear();
                              ref
                                  .read(
                                    collectionAddedDeckProvider(
                                      collectionId,
                                    ).notifier,
                                  )
                                  .refresh(searchQuery: "");
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: Theme.of(context).inputDecorationTheme.fillColor,
                    contentPadding: const EdgeInsets.symmetric(vertical: 0),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              if (searchFocusNode.hasFocus) ...[
                const SizedBox(width: 8),
                TextButton(
                  onPressed: () {
                    searchController.clear();
                    searchFocusNode.unfocus();
                    ref
                        .read(
                          collectionAddedDeckProvider(collectionId).notifier,
                        )
                        .refresh(searchQuery: "");
                  },
                  child: Text(
                    'app.cancel'.tr(),
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
