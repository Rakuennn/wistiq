import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/resources/constants/app_constants.dart';
import 'package:wistiq_project/src/core/widgets/error_dialog.dart';
import 'package:wistiq_project/src/presentation/collection/provider/collection_added_deck/collection_added_deck_notifier.dart';

class CollectionCreateDialog extends HookConsumerWidget {
  final String collectionId;

  const CollectionCreateDialog({super.key, required this.collectionId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textEditingController = useTextEditingController();

    return AlertDialog(
      title: const Text("Create Deck"),
      content: TextField(
        inputFormatters: [
          LengthLimitingTextInputFormatter(
            AppConstants.collectionNameMaxLength,
          ),
        ],
        controller: textEditingController,
        decoration: const InputDecoration(
          border: OutlineInputBorder(),
          labelText: "Deck Name",
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            textEditingController.clear();
            Navigator.pop(context);
          },
          child: Text('app.cancel'.tr()),
        ),
        TextButton(
          onPressed: () async {
            final name = textEditingController.text.trim();
            if (name.isEmpty) return;

            final result = await ref
                .read(collectionAddedDeckProvider(collectionId).notifier)
                .createDeck(name);

            result.when(
              success: (_) {
                textEditingController.clear();
                Navigator.pop(context);
              },
              failure: (error) {
                ErrorDialog.showFailure(context, error);
              },
            );
          },
          child: Text('app.create'.tr()),
        ),
      ],
    );
  }
}
