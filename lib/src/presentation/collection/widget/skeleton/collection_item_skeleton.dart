import 'package:flutter/material.dart';
import 'package:wistiq_project/resources/theme/app_sizes.dart';
import 'package:wistiq_project/src/core/utils/screen_util.dart';

class CollectionItemSkeleton extends StatelessWidget {
  const CollectionItemSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final skeletonColor = Theme.of(
      context,
    ).colorScheme.onSurface.withValues(alpha: 0.1);
    final skeletonHighlight = Theme.of(
      context,
    ).colorScheme.onSurface.withValues(alpha: 0.15);

    return Padding(
      padding: AppSizes.kPaddAll8,
      child: Container(
        height: 112.h,
        decoration: BoxDecoration(
          borderRadius: AppSizes.kRadius25,
          color: skeletonHighlight,
        ),
        child: Row(
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(16.sp),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: AppSizes.kRadius25,
                    color: skeletonColor,
                  ),
                  child: Icon(Icons.landscape),
                ),
              ),
            ),
            SizedBox(width: 24.w),
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildSkeletonLine(width: 100.w, color: skeletonColor),
                  AppSizes.kGapH16,
                  _buildSkeletonLine(width: 80.w, color: skeletonColor),
                ],
              ),
            ),
          ],
        ),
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
