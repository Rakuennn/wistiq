import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/resources/constants/app_constants.dart';
import 'package:wistiq_project/resources/localization/app_labels.dart';
import 'package:wistiq_project/resources/localization/collection_labels.dart';
import 'package:wistiq_project/src/presentation/folder/provider/collection/folder_collection_notifier.dart';
import 'package:wistiq_project/src/core/widgets/error_dialog.dart';

class FolderCollectionCreateDialog extends HookConsumerWidget {
  const FolderCollectionCreateDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textEditingController = useTextEditingController();

    return AlertDialog(
      title: Text(CollectionLabels.createTitle),
      content: TextField(
        inputFormatters: [LengthLimitingTextInputFormatter(AppConstants.collectionNameMaxLength)],
        controller: textEditingController,
        decoration: InputDecoration(labelText: CollectionLabels.nameLabel),
      ),
      actions: [
        TextButton(
          onPressed: () {
            textEditingController.clear();
            Navigator.pop(context);
          },
          child: Text(AppLabels.cancel),
        ),
        TextButton(
          onPressed: () async {
            final result = await ref
                .read(folderCollectionProvider.notifier)
                .createCollection(textEditingController.text);

            result.when(
              success: (_) {
                textEditingController.clear();
                Navigator.pop(context);
              },
              failure: (error) {
                ErrorDialog.show(context, title: 'Error', message: error.message);
              },
            );
          },
          child: Text(AppLabels.create),
        ),
      ],
    );
  }
}
