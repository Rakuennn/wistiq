import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';

class ErrorDialog extends StatelessWidget {
  final String errorCode;

  const ErrorDialog({super.key, required this.errorCode});

  static Future<void> showFailure(BuildContext context, Failure failure) {
    if (kDebugMode) {
      debugPrint('[ERROR] ${failure.errorCode} | ${failure.devInfo}');
    }
    return showDialog<void>(
      context: context,
      builder: (_) => ErrorDialog(errorCode: failure.errorCode),
    );
  }

  static Future<void> show(BuildContext context, {required String errorCode}) {
    return showDialog<void>(
      context: context,
      builder: (_) => ErrorDialog(errorCode: errorCode),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('error.title'.tr()),
      content: Text(errorCode.tr()),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('app.ok'.tr()))],
    );
  }
}
