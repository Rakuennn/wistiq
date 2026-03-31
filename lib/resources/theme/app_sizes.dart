import 'package:flutter/material.dart';
import 'package:wistiq_project/src/core/utils/screen_util.dart';

abstract class AppSizes {
  // Spacing
  static double get kSpacingXs => 4.sp;
  static double get kSpacingSm => 8.sp;
  static double get kSpacingMd => 16.sp;
  static double get kSpacingLg => 24.sp;
  static double get kSpacingXl => 32.sp;

  // Border Radius
  static BorderRadius get kRadiusSm => BorderRadius.circular(8.sp);
  static BorderRadius get kRadiusMd => BorderRadius.circular(12.sp);
  static BorderRadius get kRadiusLg => BorderRadius.circular(16.sp);
  static BorderRadius get kRadiusXl => BorderRadius.circular(20.sp);
  static BorderRadius get kRadius25 => BorderRadius.circular(25.sp);

  // Component specific
  static double get kTabHeight => 40.sp;
  static double get kBottomSheetHandleWidth => 40.sp;
  static double get kBottomSheetHandleHeight => 4.sp;

  // Padding
  static EdgeInsets get folderScreenPadding =>
      EdgeInsets.symmetric(horizontal: 24.sp, vertical: 16.sp);
  static EdgeInsets get collectionScreenPadding =>
      EdgeInsets.only(left: 16.sp, right: 16.sp, top: 12.sp, bottom: 0.sp);
  static EdgeInsets get collectionAddedDeckPadding =>
      EdgeInsets.symmetric(horizontal: 24.sp, vertical: 16.sp);
  static EdgeInsets get deckScreenPadding =>
      EdgeInsets.symmetric(horizontal: 24.sp, vertical: 16.sp);
  static EdgeInsets get kPaddAll4 => EdgeInsets.all(4.sp);
  static EdgeInsets get kPaddAll8 => EdgeInsets.all(8.sp);
  static EdgeInsets get kPaddAll16 => EdgeInsets.all(16.sp);
  static EdgeInsets get kPaddAll24 => EdgeInsets.all(24.sp);

  static EdgeInsets get kPaddRight8 => EdgeInsets.only(right: 8.sp);
  static EdgeInsets get kPaddRight16 => EdgeInsets.only(right: 16.sp);
  static EdgeInsets get kPaddRight24 => EdgeInsets.only(right: 24.sp);
  static EdgeInsets get kPaddRight32 => EdgeInsets.only(right: 32.sp);

  static EdgeInsets get kPaddLeft8 => EdgeInsets.only(left: 8.sp);
  static EdgeInsets get kPaddLeft16 => EdgeInsets.only(left: 16.sp);
  static EdgeInsets get kPaddLeft24 => EdgeInsets.only(left: 24.sp);
  static EdgeInsets get kPaddLeft32 => EdgeInsets.only(left: 32.sp);

  static EdgeInsets get kPaddH8 => EdgeInsets.symmetric(horizontal: 8.sp);
  static EdgeInsets get kPaddH16 => EdgeInsets.symmetric(horizontal: 16.sp);
  static EdgeInsets get kPaddH24 => EdgeInsets.symmetric(horizontal: 24.sp);
  static EdgeInsets get kPaddH28 => EdgeInsets.symmetric(horizontal: 28.sp);
  static EdgeInsets get kPaddH32 => EdgeInsets.symmetric(horizontal: 32.sp);
  static EdgeInsets get kPaddH40 => EdgeInsets.symmetric(horizontal: 40.sp);

  static EdgeInsets get kPaddV4 => EdgeInsets.symmetric(vertical: 4.sp);
  static EdgeInsets get kPaddV8 => EdgeInsets.symmetric(vertical: 8.sp);
  static EdgeInsets get kPaddV12 => EdgeInsets.symmetric(vertical: 12.sp);
  static EdgeInsets get kPaddV16 => EdgeInsets.symmetric(vertical: 16.sp);
  static EdgeInsets get kPaddV24 => EdgeInsets.symmetric(vertical: 24.sp);
  static EdgeInsets get kPaddV32 => EdgeInsets.symmetric(vertical: 32.sp);
  static EdgeInsets get kPaddV40 => EdgeInsets.symmetric(vertical: 40.sp);

  // Gap
  static SizedBox get kGapH4 => SizedBox(height: 4.h);
  static SizedBox get kGapH8 => SizedBox(height: 8.h);
  static SizedBox get kGapH12 => SizedBox(height: 12.h);
  static SizedBox get kGapH16 => SizedBox(height: 16.h);
  static SizedBox get kGapH20 => SizedBox(height: 20.h);
  static SizedBox get kGapH24 => SizedBox(height: 24.h);
  static SizedBox get kGapH32 => SizedBox(height: 32.h);

  static SizedBox get kGapW4 => SizedBox(width: 4.w);
  static SizedBox get kGapW8 => SizedBox(width: 8.w);
  static SizedBox get kGapW12 => SizedBox(width: 12.w);
  static SizedBox get kGapW16 => SizedBox(width: 16.w);
  static SizedBox get kGapW20 => SizedBox(width: 20.w);
  static SizedBox get kGapW24 => SizedBox(width: 24.w);
  static SizedBox get kGapW32 => SizedBox(width: 32.w);
}
