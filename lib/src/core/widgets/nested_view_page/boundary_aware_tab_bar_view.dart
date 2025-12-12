import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:wistiq_project/src/core/utils/wrapper_keep_alive.dart';
import 'package:wistiq_project/src/core/widgets/nested_view_page/nested_page_view_scope.dart';

/// A TabBarView replacement that supports nested PageView gesture handoff.
///
/// ## Overview
/// This widget allows smooth swiping between inner tabs, and when the user
/// reaches the boundary (first or last tab) and continues to drag, the gesture
/// is passed to the outer PageView for seamless navigation.
///
/// ## How It Works
/// 1. Uses manual gesture handling via [GestureDetector]
/// 2. Inner PageView uses [NeverScrollableScrollPhysics] (controlled manually)
/// 3. Detects boundary conditions and routes gestures accordingly:
///    - Not at boundary → moves inner PageView
///    - At boundary + drag away → moves outer PageView
///
/// ## Usage
/// ```dart
/// 1. Wrap your outer PageView with NestedPageViewScope
/// NestedPageViewScope(
///   outerController: _outerPageController,
///   child: PageView(
///     controller: _outerPageController,
///     physics: const NeverScrollableScrollPhysics(), // Disable on inner pages
///     children: [HomePage(), FolderTabBar(), ProfilePage()],
///   ),
/// )
///
/// 2. Use BoundaryAwareTabBarView inside TabController
/// DefaultTabController(
///   length: 2,
///   child: Scaffold(
///     appBar: AppBar(bottom: TabBar(...)),
///     body: BoundaryAwareTabBarView(
///       children: [Tab1(), Tab2()],
///     ),
///   ),
/// )
/// ```
///
/// ## Requirements
/// - Must be wrapped in [NestedPageViewScope] to pass gestures to outer
/// - Outer PageView should use [NeverScrollableScrollPhysics] when this widget
///   is visible (use conditional physics based on current page index)
/// - Must be within a [DefaultTabController] or provide a [TabController]
///
/// ## Pros
/// - Smooth drag animation like native PageView
/// - Seamless transition from inner to outer PageView
/// - No gesture conflicts between nested PageViews
/// - Works with TabBar indicator synchronization
///
/// ## Cons
/// - Manual gesture handling is more complex than native PageView
/// - Hardcoded outer page count (currently 3) in [_onHorizontalDragEnd]
/// - Tightly coupled with [NestedPageViewScope]
/// - Cannot use custom physics (inner always uses NeverScrollable)
///
/// ## Maintenance Notes
/// - If outer page count changes, update line 148: `targetPage.clamp(0, 2)`
/// - Animation duration is hardcoded at 300ms in multiple places
/// - Velocity threshold for fling is 300 pixels/second
///
/// ## Known Risks
/// - Direct position manipulation via [correctPixels] and [notifyListeners]
///   bypasses normal scroll physics, may cause issues in edge cases
/// - No accessibility support for drag gestures (consider adding buttons)
/// - TabController sync may lag slightly during fast swipes
class BoundaryAwareTabBarView extends StatefulWidget {
  const BoundaryAwareTabBarView({
    super.key,
    required this.children,
    this.controller,
    this.physics,
    this.dragStartBehavior = DragStartBehavior.start,
    this.viewportFraction = 1.0,
    this.clipBehavior = Clip.hardEdge,
    this.lazyLoad = true,
  });

  /// Child widgets for each tab page.
  final List<Widget> children;

  /// Optional TabController. If null, uses [DefaultTabController.of(context)].
  final TabController? controller;

  /// Scroll physics (currently ignored, inner always uses NeverScrollable).
  final ScrollPhysics? physics;

  /// How drag start should be handled.
  final DragStartBehavior dragStartBehavior;

  /// Fraction of viewport each page occupies.
  final double viewportFraction;

  /// How to clip children.
  final Clip clipBehavior;

  /// If true, children are only built when their page is first visited.
  /// Uses [WrapperKeepAlive] to maintain state after initial build.
  /// Default is false (all children built immediately).
  final bool lazyLoad;

  @override
  State<BoundaryAwareTabBarView> createState() => _BoundaryAwareTabBarViewState();
}

class _BoundaryAwareTabBarViewState extends State<BoundaryAwareTabBarView> {
  late PageController _pageController;
  TabController? _tabController;

  /// Tracks if we're currently dragging the outer PageView.
  bool _isDraggingOuter = false;

  /// Tracks which pages have been loaded (for lazy loading).
  late Set<int> _loadedIndexes;

  @override
  void initState() {
    super.initState();
    // Initialize with the initial tab index
    _loadedIndexes = {0};
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateTabController();
  }

  void _updateTabController() {
    final newController = widget.controller ?? DefaultTabController.of(context);
    if (newController != _tabController) {
      _tabController?.removeListener(_handleTabChange);
      _tabController = newController;
      _tabController?.addListener(_handleTabChange);
      _initPageController();
    }
  }

  void _initPageController() {
    _pageController = PageController(
      initialPage: _tabController?.index ?? 0,
      viewportFraction: widget.viewportFraction,
    );
  }

  /// Syncs PageView position when tab is changed programmatically.
  void _handleTabChange() {
    if (_tabController != null && _pageController.hasClients) {
      _pageController.animateToPage(
        _tabController!.index,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _tabController?.removeListener(_handleTabChange);
    _pageController.dispose();
    super.dispose();
  }

  /// Returns true if inner PageView is at the leftmost position.
  bool get _isAtLeftBoundary {
    if (!_pageController.hasClients) return false;
    return _pageController.position.pixels <= _pageController.position.minScrollExtent;
  }

  /// Returns true if inner PageView is at the rightmost position.
  bool get _isAtRightBoundary {
    if (!_pageController.hasClients) return false;
    return _pageController.position.pixels >= _pageController.position.maxScrollExtent;
  }

  void _onHorizontalDragStart(DragStartDetails details) {
    _isDraggingOuter = false;
  }

  void _onHorizontalDragUpdate(DragUpdateDetails details) {
    final scope = NestedPageViewScope.of(context);
    final dx = details.delta.dx;

    // Determine if gesture should pass to outer PageView
    // - At right boundary + dragging left = go to next outer page
    // - At left boundary + dragging right = go to previous outer page
    final shouldPassToOuter = (_isAtRightBoundary && dx < 0) || (_isAtLeftBoundary && dx > 0);

    if (shouldPassToOuter && scope != null && scope.outerController.hasClients) {
      _isDraggingOuter = true;

      // Move outer PageView directly
      final currentPixels = scope.outerController.position.pixels;
      final newPixels = (currentPixels - dx).clamp(
        scope.outerController.position.minScrollExtent,
        scope.outerController.position.maxScrollExtent,
      );
      scope.outerController.position.correctPixels(newPixels);
      scope.outerController.position.notifyListeners();
    } else if (!_isDraggingOuter) {
      // Move inner PageView
      if (_pageController.hasClients) {
        final currentPixels = _pageController.position.pixels;
        final newPixels = (currentPixels - dx).clamp(
          _pageController.position.minScrollExtent,
          _pageController.position.maxScrollExtent,
        );
        _pageController.position.correctPixels(newPixels);
        _pageController.position.notifyListeners();
      }
    } else {
      // Continue moving outer if already started with outer
      if (scope != null && scope.outerController.hasClients) {
        final currentPixels = scope.outerController.position.pixels;
        final newPixels = (currentPixels - dx).clamp(
          scope.outerController.position.minScrollExtent,
          scope.outerController.position.maxScrollExtent,
        );
        scope.outerController.position.correctPixels(newPixels);
        scope.outerController.position.notifyListeners();
      }
    }
  }

  void _onHorizontalDragEnd(DragEndDetails details) {
    final scope = NestedPageViewScope.of(context);
    final velocity = details.velocity.pixelsPerSecond.dx;

    if (_isDraggingOuter && scope != null && scope.outerController.hasClients) {
      // Snap outer to nearest page based on velocity
      final currentPage = scope.outerController.page ?? 0;
      int targetPage;

      if (velocity.abs() > 300) {
        // Fling detected - go in direction of velocity
        targetPage = velocity > 0 ? currentPage.floor() : currentPage.ceil();
      } else {
        // No fling - snap to nearest page
        targetPage = currentPage.round();
      }

      // MAINTENANCE: Update this value if outer page count changes
      scope.outerController.animateToPage(
        targetPage.clamp(0, 2), // 3 pages: Home(0), Folder(1), Profile(2)
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    } else if (_pageController.hasClients) {
      // Snap inner to nearest page
      final currentPage = _pageController.page ?? 0;
      int targetPage;

      if (velocity.abs() > 300) {
        targetPage = velocity > 0 ? currentPage.floor() : currentPage.ceil();
      } else {
        targetPage = currentPage.round();
      }

      _pageController.animateToPage(
        targetPage.clamp(0, widget.children.length - 1),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );

      // Sync tab controller
      if (_tabController != null && _tabController!.index != targetPage) {
        _tabController!.animateTo(targetPage.clamp(0, widget.children.length - 1));
      }
    }

    _isDraggingOuter = false;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragStart: _onHorizontalDragStart,
      onHorizontalDragUpdate: _onHorizontalDragUpdate,
      onHorizontalDragEnd: _onHorizontalDragEnd,
      behavior: HitTestBehavior.opaque,
      child: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(), // Manual gesture control
        dragStartBehavior: widget.dragStartBehavior,
        clipBehavior: widget.clipBehavior,
        onPageChanged: _onPageChanged,
        children: _buildChildren(),
      ),
    );
  }

  /// Called when page changes to update loaded indexes for lazy loading.
  void _onPageChanged(int index) {
    if (widget.lazyLoad && !_loadedIndexes.contains(index)) {
      setState(() {
        _loadedIndexes = {..._loadedIndexes, index};
      });
    }
  }

  /// Builds children based on lazy loading setting.
  List<Widget> _buildChildren() {
    if (!widget.lazyLoad) {
      // No lazy loading - return all children directly
      return widget.children;
    }

    // Lazy loading - only build visited pages
    return [
      for (int i = 0; i < widget.children.length; i++)
        _loadedIndexes.contains(i)
            ? WrapperKeepAlive(wantKeepAlive: true, child: widget.children[i])
            : const SizedBox.shrink(),
    ];
  }
}
