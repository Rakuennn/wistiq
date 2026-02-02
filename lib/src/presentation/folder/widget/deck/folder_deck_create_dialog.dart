import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/resources/constants/app_constants.dart';
import 'package:wistiq_project/src/presentation/folder/provider/deck/folder_deck_notifier.dart';
import 'package:wistiq_project/src/core/widgets/error_dialog.dart';

class FolderDeckCreateDialog extends HookConsumerWidget {
  const FolderDeckCreateDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textEditingController = useTextEditingController();

    return AlertDialog(
      title: Text('deck.create_title'.tr()),
      content: TextField(
        inputFormatters: [LengthLimitingTextInputFormatter(AppConstants.deckNameMaxLength)],
        controller: textEditingController,
        decoration: InputDecoration(labelText: 'deck.name_label'.tr()),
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
            final result = await ref
                .read(folderDeckNotifierProvider.notifier)
                .createDeck(textEditingController.text);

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
