import 'package:flutter/material.dart';
import 'package:wistiq_project/resources/theme/app_sizes.dart';
import 'package:wistiq_project/src/core/utils/screen_util.dart';

class CollectionStatusSkeleton extends StatelessWidget {
  const CollectionStatusSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final skeletonColor = Theme.of(
      context,
    ).colorScheme.onSurface.withValues(alpha: 0.1);
    final skeletonHighlight = Theme.of(
      context,
    ).colorScheme.onSurface.withValues(alpha: 0.15);

    return Container(
      height: 86.h,
      decoration: BoxDecoration(
        border: Border.all(color: skeletonColor),
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildSkeletonLine(width: 40.w, color: skeletonColor),
          SizedBox(height: 4.h),
          _buildSkeletonLine(width: 80.w, color: skeletonHighlight),
        ],
      ),
    );
  }

  Widget _buildSkeletonLine({required double width, required Color color}) {
    return Container(
      height: 16.h,
      width: width,
      decoration: BoxDecoration(borderRadius: AppSizes.kRadiusMd, color: color),
    );
  }
}
