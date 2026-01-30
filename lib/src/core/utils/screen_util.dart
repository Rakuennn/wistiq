import 'package:flutter/material.dart';

class ScreenUtil {
  static late double _screenWidth;
  static late double _screenHeight;
  static late double _designWidth;
  static late double _designHeight;

  static bool _initialized = false;

  static void init(BuildContext context, {double designWidth = 375, double designHeight = 812}) {
    if (_initialized) return;

    final size = MediaQuery.of(context).size;
    _screenWidth = size.width;
    _screenHeight = size.height;
    _designWidth = designWidth;
    _designHeight = designHeight;
    _initialized = true;
  }

  static double get scaleWidth => _screenWidth / _designWidth;
  static double get scaleHeight => _screenHeight / _designHeight;
  static double get scaleText => scaleWidth < scaleHeight ? scaleWidth : scaleHeight;
  static double get screenWidth => _screenWidth;
  static double get screenHeight => _screenHeight;
}

extension SizeExtension on num {

  //Scaled Width
  double get w => this * ScreenUtil.scaleWidth;

  //Scaled Height
  double get h => this * ScreenUtil.scaleHeight;
  
  //Scaled Pixels 
  double get sp => this * ScreenUtil.scaleText;

  //Radius
  double get r => this * ScreenUtil.scaleWidth;
}
