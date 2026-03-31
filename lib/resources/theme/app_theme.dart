import 'package:flutter/material.dart';
import 'package:wistiq_project/resources/theme/app_colors.dart';
import 'package:wistiq_project/src/core/utils/screen_util.dart';

class AppTheme {
  static ThemeData createTheme(AppColors colors) {
    final isLight = colors == AppColors.light;
    final fontFamily = 'Sora';

    return ThemeData(
      fontFamily: fontFamily,
      useMaterial3: true,
      highlightColor: colors.highlightColor,
      colorScheme: ColorScheme(
        brightness: isLight ? Brightness.light : Brightness.dark,
        primary: colors.primary,
        onPrimary: colors.onPrimary,
        secondary: colors.secondary,
        onSecondary: colors.onSecondary,
        error: colors.error,
        onError: colors.onPrimary,
        surface: colors.background,
        onSurface: colors.textPrimary,
      ),
      scaffoldBackgroundColor: colors.background,
      cardColor: colors.cardBackground,
      dividerColor: colors.divider,
      appBarTheme: AppBarTheme(
        backgroundColor: colors.background,
        foregroundColor: colors.textPrimary,
        elevation: 0,
        centerTitle: true,
        scrolledUnderElevation: 0,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colors.background,
        indicatorColor: Colors.transparent,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
        elevation: 0,
      ),
      tabBarTheme: TabBarThemeData(
        labelStyle: TextStyle(color: colors.textPrimary),
        unselectedLabelStyle: TextStyle(color: colors.textSecondary),
        dividerColor: colors.divider,
        indicatorColor: colors.primary,
        indicatorSize: TabBarIndicatorSize.tab,
        splashFactory: NoSplash.splashFactory,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(overlayColor: colors.textPrimary),
      ),
      textTheme: TextTheme(
        displayLarge: TextStyle(
          color: colors.textPrimary,
          fontSize: 48.sp,
          fontWeight: FontWeight.normal,
        ),
        displayMedium: TextStyle(
          color: colors.textPrimary,
          fontSize: 24.sp,
          fontWeight: FontWeight.normal,
        ),
        headlineLarge: TextStyle(
          color: colors.textPrimary,
          fontSize: 32.sp,
          fontWeight: FontWeight.bold,
        ),
        headlineMedium: TextStyle(
          color: colors.textPrimary,
          fontSize: 28.sp,
          fontWeight: FontWeight.w600,
        ),
        headlineSmall: TextStyle(
          color: colors.textPrimary,
          fontSize: 24.sp,
          fontWeight: FontWeight.w500,
        ),
        titleLarge: TextStyle(
          color: colors.textPrimary,
          fontSize: 20.sp,
          fontWeight: FontWeight.w500,
        ),
        titleMedium: TextStyle(
          color: colors.textPrimary,
          fontSize: 16.sp,
          fontWeight: FontWeight.w500,
        ),
        titleSmall: TextStyle(
          color: colors.textPrimary,
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
        bodyLarge: TextStyle(
          color: colors.textPrimary,
          fontSize: 14.sp,
          fontWeight: FontWeight.normal,
        ),
        bodyMedium: TextStyle(
          color: colors.textPrimary,
          fontSize: 12.sp,
          fontWeight: FontWeight.normal,
        ),
        bodySmall: TextStyle(
          color: colors.textSecondary,
          fontSize: 8.sp,
          fontWeight: FontWeight.normal,
        ),
        labelLarge: TextStyle(
          color: colors.textPrimary,
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
        labelMedium: TextStyle(
          color: colors.textPrimary,
          fontSize: 12.sp,
          fontWeight: FontWeight.w500,
        ),
        labelSmall: TextStyle(
          color: colors.textPrimary,
          fontSize: 11.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
      iconTheme: IconThemeData(color: colors.textPrimary, size: 24.sp),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.searchBarBackground,
        focusColor: colors.searchBarBackground,
        hoverColor: colors.searchBarBackground,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
