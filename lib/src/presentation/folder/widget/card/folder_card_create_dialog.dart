import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/resources/constants/app_constants.dart';
import 'package:wistiq_project/resources/localization/app_labels.dart';
import 'package:wistiq_project/resources/localization/card_labels.dart';
import 'package:wistiq_project/resources/theme/app_sizes.dart';
import 'package:wistiq_project/src/presentation/folder/provider/card/folder_card_notifier.dart';
import 'package:wistiq_project/src/core/widgets/error_dialog.dart';

class FolderCardCreateDialog extends HookConsumerWidget {
  const FolderCardCreateDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final frontController = useTextEditingController();
    final backController = useTextEditingController();

    return AlertDialog(
      title: Text(CardLabels.createTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            inputFormatters: [LengthLimitingTextInputFormatter(AppConstants.cardFrontMaxLength)],
            controller: frontController,
            decoration: InputDecoration(labelText: CardLabels.frontLabel),
          ),
          AppSizes.kGapH16,
          TextField(
            inputFormatters: [LengthLimitingTextInputFormatter(AppConstants.cardBackMaxLength)],
            controller: backController,
            decoration: InputDecoration(labelText: CardLabels.backLabel),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            frontController.clear();
            backController.clear();
            Navigator.pop(context);
          },
          child: Text(AppLabels.cancel),
        ),
        TextButton(
          onPressed: () async {
            final result = await ref
                .read(folderCardNotifierProvider.notifier)
                .createCard(frontController.text, backController.text);

            result.when(
              success: (_) {
                frontController.clear();
                backController.clear();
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
