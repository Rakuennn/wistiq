import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:wistiq_project/resources/theme/app_sizes.dart';
import 'package:wistiq_project/src/core/utils/screen_util.dart';

class FolderErrorPage extends StatelessWidget {
  final String error;
  final VoidCallback onRetry;

  const FolderErrorPage({
    super.key,
    required this.error,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        SizedBox(
          height: ScreenUtil.screenHeight * 0.7,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'error.message'.tr(namedArgs: {'error': error}),
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              AppSizes.kGapH16,
              FilledButton(
                onPressed: onRetry,
                child: Text(
                  'app.retry'.tr(),
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
