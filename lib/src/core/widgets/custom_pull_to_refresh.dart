import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

/// Theme data for CustomPullToRefresh spinner
@immutable
class PullToRefreshTheme {
  /// Background color of the spinner container
  final Color backgroundColor;

  /// Color when refresh is active
  final Color activeColor;

  /// Color when refresh is inactive (pulling)
  final Color inactiveColor;

  /// Shadow color for the spinner container
  final Color shadowColor;

  const PullToRefreshTheme({
    this.backgroundColor = Colors.white,
    this.activeColor = Colors.blue,
    this.inactiveColor = Colors.grey,
    this.shadowColor = const Color(0x1A000000),
  });

  /// Create theme from app's ColorScheme
  factory PullToRefreshTheme.fromColorScheme(ColorScheme scheme) {
    return PullToRefreshTheme(
      backgroundColor: scheme.surface,
      activeColor: scheme.primary,
      inactiveColor: scheme.outline,
      shadowColor: scheme.shadow.withValues(alpha: 0.1),
    );
  }

  /// Dark theme preset
  static const dark = PullToRefreshTheme(
    backgroundColor: Color(0xFF2C2C2C),
    activeColor: Color(0xFF64B5F6),
    inactiveColor: Color(0xFF757575),
    shadowColor: Color(0x40000000),
  );

  /// Light theme preset
  static const light = PullToRefreshTheme();
}

/// Customizable pull-to-refresh widget with push content behavior
class CustomPullToRefresh extends HookWidget {
  /// The scrollable content
  final Widget child;

  /// Callback when refresh is triggered
  final Future<void> Function() onRefresh;

  /// Callback after snap back animation completes (optional)
  final VoidCallback? onAnimationComplete;

  /// Distance to pull before triggering refresh (default: 80)
  final double refreshTriggerDistance;

  /// Minimum time to show refresh animation (default: 1500ms)
  final Duration minimumRefreshDuration;

  /// Snap back animation duration (default: 300ms)
  final Duration snapBackDuration;

  /// Size of the spinner container (default: 40)
  final double spinnerSize;

  /// Spinner icon size (default: 24)
  final double spinnerIconSize;

  /// Custom spinner widget (optional)
  final Widget? customSpinner;

  /// Theme for spinner colors (uses light theme by default)
  final PullToRefreshTheme? theme;

  const CustomPullToRefresh({
    super.key,
    required this.child,
    required this.onRefresh,
    this.onAnimationComplete,
    this.refreshTriggerDistance = 80,
    this.minimumRefreshDuration = const Duration(milliseconds: 1500),
    this.snapBackDuration = const Duration(milliseconds: 300),
    this.spinnerSize = 40,
    this.spinnerIconSize = 24,
    this.customSpinner,
    this.theme,
  });

  @override
  Widget build(BuildContext context) {
    // Check if widget is still mounted before updating state
    final isMounted = useIsMounted();

    // State hooks
    final pullDistance = useState(0.0);
    final isRefreshing = useState(false);

    // Animation controllers
    final spinnerController = useAnimationController(duration: const Duration(milliseconds: 800));
    final snapBackController = useAnimationController(duration: snapBackDuration);
    final snapBackAnimation = useState<Animation<double>?>(null);

    // Memoized progress calculation
    final progress = useMemoized(
      () => (pullDistance.value / refreshTriggerDistance).clamp(0.0, 1.0),
      [pullDistance.value, refreshTriggerDistance],
    );

    // Resolve theme - use provided theme, or create from context, or use default
    final resolvedTheme = useMemoized(
      () => theme ?? PullToRefreshTheme.fromColorScheme(Theme.of(context).colorScheme),
      [theme],
    );

    // Snap back animation callback
    final animateSnapBack =
        useCallback<
          void Function({required double from, required double to, VoidCallback? onComplete})
        >(({required double from, required double to, VoidCallback? onComplete}) {
          snapBackAnimation.value = Tween<double>(
            begin: from,
            end: to,
          ).animate(CurvedAnimation(parent: snapBackController, curve: Curves.easeOutCubic));

          snapBackController.forward(from: 0).then((_) {
            if (isMounted()) {
              onComplete?.call();
            }
          });
        }, [snapBackController, isMounted]);

    // Snap back animation listener
    useEffect(() {
      void listener() {
        if (snapBackAnimation.value != null && isMounted()) {
          pullDistance.value = snapBackAnimation.value!.value;
        }
      }

      snapBackController.addListener(listener);
      return () => snapBackController.removeListener(listener);
    }, [snapBackController]);

    // Spinner rotation control
    useEffect(() {
      if (isRefreshing.value) {
        spinnerController.repeat();
      } else {
        spinnerController.stop();
      }
      return null;
    }, [isRefreshing.value]);

    // Handle scroll notification callback
    final handleScrollNotification = useCallback<bool Function(ScrollNotification)>((notification) {
      if (notification is ScrollStartNotification) {
        snapBackController.stop();
      }

      if (notification is OverscrollNotification &&
          notification.overscroll < 0 &&
          !isRefreshing.value) {
        pullDistance.value += notification.overscroll.abs() * 0.4;
        pullDistance.value = pullDistance.value.clamp(0.0, refreshTriggerDistance * 1.5);
      }

      if (notification is ScrollEndNotification) {
        _handleScrollEnd(
          pullDistance: pullDistance,
          isRefreshing: isRefreshing,
          isMounted: isMounted,
          animateSnapBack: animateSnapBack,
        );
      }

      return false;
    }, [snapBackController, isRefreshing.value, pullDistance.value]);

    return NotificationListener<ScrollNotification>(
      onNotification: handleScrollNotification,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Transform.translate(offset: Offset(0, pullDistance.value), child: child),
          Positioned(
            top: pullDistance.value - spinnerSize - 10,
            left: 0,
            right: 0,
            child: RepaintBoundary(
              child: _RefreshSpinner(
                isVisible: pullDistance.value > 10,
                isRefreshing: isRefreshing.value,
                progress: progress,
                spinnerController: spinnerController,
                size: spinnerSize,
                iconSize: spinnerIconSize,
                theme: resolvedTheme,
                customSpinner: customSpinner,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _handleScrollEnd({
    required ValueNotifier<double> pullDistance,
    required ValueNotifier<bool> isRefreshing,
    required bool Function() isMounted,
    required void Function({required double from, required double to, VoidCallback? onComplete})
    animateSnapBack,
  }) {
    if (pullDistance.value >= refreshTriggerDistance && !isRefreshing.value) {
      isRefreshing.value = true;

      if (pullDistance.value != refreshTriggerDistance) {
        animateSnapBack(from: pullDistance.value, to: refreshTriggerDistance);
      }

      Future.delayed(minimumRefreshDuration).then((_) {
        if (!isMounted()) return;

        isRefreshing.value = false;
        animateSnapBack(
          from: refreshTriggerDistance,
          to: 0,
          onComplete: () {
            onRefresh();
            onAnimationComplete?.call();
          },
        );
      });
    } else if (!isRefreshing.value) {
      animateSnapBack(from: pullDistance.value, to: 0);
    }
  }
}

/// Separated spinner widget for better performance
class _RefreshSpinner extends StatelessWidget {
  final bool isVisible;
  final bool isRefreshing;
  final double progress;
  final AnimationController spinnerController;
  final double size;
  final double iconSize;
  final PullToRefreshTheme theme;
  final Widget? customSpinner;

  const _RefreshSpinner({
    required this.isVisible,
    required this.isRefreshing,
    required this.progress,
    required this.spinnerController,
    required this.size,
    required this.iconSize,
    required this.theme,
    this.customSpinner,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 150),
      opacity: isVisible ? 1.0 : 0.0,
      child: Center(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: theme.backgroundColor,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(color: theme.shadowColor, blurRadius: 8, offset: const Offset(0, 2)),
            ],
          ),
          child: Center(child: customSpinner ?? _buildDefaultSpinner()),
        ),
      ),
    );
  }

  Widget _buildDefaultSpinner() {
    if (isRefreshing) {
      return RotationTransition(
        turns: spinnerController,
        child: Icon(Icons.refresh, size: iconSize, color: theme.activeColor),
      );
    }

    return Transform.rotate(
      angle: progress * math.pi * 2,
      child: Icon(
        Icons.refresh,
        size: iconSize,
        color: progress >= 1.0 ? theme.activeColor : theme.inactiveColor,
      ),
    );
  }
}
