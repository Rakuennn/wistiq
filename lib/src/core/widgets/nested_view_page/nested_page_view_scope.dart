import 'package:flutter/material.dart';

/// Provides communication channel between nested PageViews.
///
/// ## Overview
/// This InheritedWidget allows a child [BoundaryAwareTabBarView] to access
/// and control the parent PageView's controller when gesture handoff is needed.
///
/// ## Usage
/// ```dart
/// Wrap your outer PageView with NestedPageViewScope
/// NestedPageViewScope(
///   outerController: _pageController,
///   onChildBoundaryDrag: (details) {}, // Optional callback
///   onChildBoundaryDragEnd: (details) {}, // Optional callback
///   child: PageView(
///     controller: _pageController,
///     children: [...],
///   ),
/// )
///
/// Access from child widget
/// final scope = NestedPageViewScope.of(context);
/// if (scope != null) {
///   scope.outerController.animateToPage(...);
/// }
/// ```
///
/// ## Maintenance Notes
/// - Callbacks are optional and primarily for analytics/debugging
/// - Actual gesture handling is done by [BoundaryAwareTabBarView]
class NestedPageViewScope extends InheritedWidget {
  const NestedPageViewScope({
    super.key,
    required super.child,
    required this.outerController,
    this.onChildBoundaryDrag,
    this.onChildBoundaryDragEnd,
  });

  /// Controller for the outer (parent) PageView.
  final PageController outerController;

  /// Called when child is at boundary and user continues to drag.
  /// Useful for analytics or debugging.
  final void Function(DragUpdateDetails details)? onChildBoundaryDrag;

  /// Called when the boundary drag ends.
  /// Useful for analytics or debugging.
  final void Function(DragEndDetails details)? onChildBoundaryDragEnd;

  /// Find the nearest [NestedPageViewScope] ancestor.
  /// Returns null if not found.
  static NestedPageViewScope? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<NestedPageViewScope>();
  }

  @override
  bool updateShouldNotify(NestedPageViewScope oldWidget) {
    return outerController != oldWidget.outerController;
  }
}
