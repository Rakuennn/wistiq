import 'package:flutter/material.dart';
import 'package:wistiq_project/resources/localization/app_labels.dart';

class ErrorDialog extends StatelessWidget {
  final String title;
  final String message;

  const ErrorDialog({super.key, required this.title, required this.message});

  static Future<void> show(BuildContext context, {required String title, required String message}) {
    return showDialog<void>(
      context: context,
      builder: (_) => ErrorDialog(title: title, message: message),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text(AppLabels.ok))],
    );
  }
}
