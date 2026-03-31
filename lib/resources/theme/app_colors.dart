import 'dart:ui';

class AppColors {
  final Color primary;
  final Color onPrimary;
  final Color secondary;
  final Color onSecondary;
  final Color background;
  final Color highlightColor;
  final Color surface;
  final Color cardBackground;
  final Color textPrimary;
  final Color textSecondary;
  final Color divider;
  final Color border;
  final Color error;
  final Color success;
  final Color searchBarBackground;

  const AppColors({
    required this.primary,
    required this.onPrimary,
    required this.secondary,
    required this.onSecondary,
    required this.background,
    required this.highlightColor,
    required this.surface,
    required this.cardBackground,
    required this.textPrimary,
    required this.textSecondary,
    required this.divider,
    required this.border,
    required this.error,
    required this.success,
    required this.searchBarBackground,
  });

  static const AppColors light = AppColors(
    primary: Color(0xFF6366F1),
    onPrimary: Color(0xFFFFFFFF),
    secondary: Color(0xFF22D3EE),
    onSecondary: Color(0xFFFFFFFF),
    background: Color(0xFFF9FAFB),
    highlightColor: Color(0xFF6366F1),
    surface: Color(0xFFFFFFFF),
    cardBackground: Color(0xFFFFFFFF),
    textPrimary: Color(0xFF111827),
    textSecondary: Color(0xFF6B7280),
    border: Color(0xFFE5E7EB),
    divider: Color(0xFFE5E7EB),
    error: Color(0xFFEF4444),
    success: Color(0xFF10B981),
    searchBarBackground: Color(0xFF374151),
  );

  static const AppColors dark = AppColors(
    primary: Color(0xFFFFFFFF),
    onPrimary: Color(0xFF000000),
    secondary: Color(0x66FFFFFF),
    onSecondary: Color(0xFFFFFFFF),
    background: Color(0xFF242424),
    highlightColor: Color.fromARGB(255, 0, 0, 0),
    surface: Color(0xFF1F2937),
    cardBackground: Color(0xFF1F2937),
    textPrimary: Color(0xFFF9FAFB),
    textSecondary: Color(0xFF9CA3AF),
    border: Color(0xFF374151),
    divider: Color(0x66FFFFFF),
    error: Color(0xFFEF4444),
    success: Color(0xFF10B981),
    searchBarBackground: Color(0xFF484848),
  );
}
