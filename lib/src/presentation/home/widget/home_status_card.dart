import 'package:flutter/material.dart';
import 'package:wistiq_project/src/core/utils/screen_util.dart';

class HomeStatusCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const HomeStatusCard({
    super.key,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110.w,
      height: 86.h,
      decoration: BoxDecoration(
        border: Border.all(color: color),
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(value, style: Theme.of(context).textTheme.displayMedium),
          SizedBox(height: 4.h),
          Text(title, style: Theme.of(context).textTheme.bodyLarge),
        ],
      ),
    );
  }
}
