import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:wistiq_project/src/core/utils/wrapper_keep_alive.dart';

class NestedPageView extends StatefulWidget {
  /// Whether to cache scrollable pages.
  /// Not caching may cause gesture events to be lost when pages are destroyed.
  final bool wantKeepAlive;
  final Axis scrollDirection;
  final bool reverse;
  final PageController? controller;
  final ScrollPhysics? physics;
  final bool pageSnapping;
  final ValueChanged<int>? onPageChanged;
  final SliverChildDelegate childrenDelegate;
  final DragStartBehavior dragStartBehavior;
  final bool allowImplicitScrolling;
  final String? restorationId;
  final Clip clipBehavior;
  final HitTestBehavior hitTestBehavior;
  final ScrollBehavior? scrollBehavior;
  final bool padEnds;
  NestedPageView({
    super.key,
    this.scrollDirection = Axis.horizontal,
    this.reverse = false,
    this.controller,
    this.physics,
    this.pageSnapping = true,
    this.onPageChanged,
    List<Widget> children = const <Widget>[],
    this.dragStartBehavior = DragStartBehavior.start,
    this.allowImplicitScrolling = false,
    this.restorationId,
    this.clipBehavior = Clip.hardEdge,
    this.hitTestBehavior = HitTestBehavior.opaque,
    this.scrollBehavior,
    this.padEnds = true,
    this.wantKeepAlive = true,
  }) : childrenDelegate = SliverChildListDelegate(children);
  NestedPageView.builder({
    super.key,
    this.scrollDirection = Axis.horizontal,
    this.reverse = false,
    this.controller,
    this.physics,
    this.pageSnapping = true,
    this.onPageChanged,
    required NullableIndexedWidgetBuilder itemBuilder,
    ChildIndexGetter? findChildIndexCallback,
    int? itemCount,
    this.dragStartBehavior = DragStartBehavior.start,
    this.allowImplicitScrolling = false,
    this.restorationId,
    this.clipBehavior = Clip.hardEdge,
    this.hitTestBehavior = HitTestBehavior.opaque,
    this.scrollBehavior,
    this.padEnds = true,
    this.wantKeepAlive = true,
  }) : childrenDelegate = SliverChildBuilderDelegate(
         itemBuilder,
         findChildIndexCallback: findChildIndexCallback,
         childCount: itemCount,
       );
  const NestedPageView.custom({
    super.key,
    this.scrollDirection = Axis.horizontal,
    this.reverse = false,
    this.controller,
    this.physics,
    this.pageSnapping = true,
    this.onPageChanged,
    required this.childrenDelegate,
    this.dragStartBehavior = DragStartBehavior.start,
    this.allowImplicitScrolling = false,
    this.restorationId,
    this.clipBehavior = Clip.hardEdge,
    this.hitTestBehavior = HitTestBehavior.opaque,
    this.scrollBehavior,
    this.padEnds = true,
    this.wantKeepAlive = true,
  });
  @override
  State<NestedPageView> createState() => _NestedPageViewState();
}

class _NestedPageViewState extends State<NestedPageView> {
  int _lastReportedPage = 0;
  late PageController _controller;
  bool? _ignoreOverscroll;
  ScrollDragController? _dragController;
  @override
  void initState() {
    super.initState();
    _initController();
    _lastReportedPage = _controller.initialPage;
  }

  void _initController() {
    _controller = widget.controller ?? PageController();
  }

  @override
  void didUpdateWidget(NestedPageView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      if (oldWidget.controller == null) {
        _controller.dispose();
      }
      _initController();
    }
  }

  @override
  void dispose() {
    _dragController?.dispose();
    _dragController = null;
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  AxisDirection _getDirection(BuildContext context) {
    switch (widget.scrollDirection) {
      case Axis.horizontal:
        assert(debugCheckHasDirectionality(context));
        final TextDirection textDirection = Directionality.of(context);
        final AxisDirection axisDirection = textDirectionToAxisDirection(textDirection);
        return widget.reverse ? flipAxisDirection(axisDirection) : axisDirection;
      case Axis.vertical:
        return widget.reverse ? AxisDirection.up : AxisDirection.down;
    }
  }

  /// Handle scroll notification from children
  bool _handleNotification(BuildContext context, ScrollNotification notification) {
    // Don't handle default scroll events (depth 0)
    if (notification.depth == 0) {
      return false;
    }
    // Get current scroll position
    final position = _controller.position;
    // Not accepting user offset
    if (!position.physics.shouldAcceptUserOffset(position)) {
      return false;
    }
    // If scroll direction doesn't match
    if (position.axis != notification.metrics.axis) {
      return false;
    }
    // Handle overscroll notification
    if (notification is OverscrollNotification) {
      // If parent notified to ignore overscroll
      if (_ignoreOverscroll == true) {
        return false;
      }
      // Callback when drag is cancelled
      void dragCancelCallback() => _dragController = null;
      // Create drag controller for this position
      _dragController ??=
          position.drag(DragStartDetails(), dragCancelCallback) as ScrollDragController;
      // If drag details exist, update the drag
      if (notification.dragDetails != null) {
        _dragController?.update(notification.dragDetails!);
      }
      // Check if this view is also at edge
      if (position.hasPixels && position.atEdge) {
        // Send notification to parent for multi-level nesting
        NestedScrollNotification(
          metrics: notification.metrics,
          context: notification.context,
          expectType: runtimeType,
          callback: () => _ignoreOverscroll = true,
        ).dispatch(context);
      }
      // Consume the notification
      return true;
    }
    // Handle scroll end notification
    if (notification is ScrollEndNotification) {
      if (notification.dragDetails != null) {
        // Still has drag data, continue processing
        _dragController?.end(notification.dragDetails!);
      } else {
        // No drag data, cancel and reset position
        _dragController?.cancel();
      }
      _dragController?.dispose();
      _dragController = _ignoreOverscroll = null;
      return false;
    }
    // Handle nested scroll notification
    if (notification is NestedScrollNotification) {
      if (runtimeType == notification.expectType) {
        // Notify child to ignore overscroll
        notification.callback();
        // Consume notification
        return true;
      } else {
        return false;
      }
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final AxisDirection axisDirection = _getDirection(context);
    final ScrollPhysics physics =
        _ForceImplicitScrollPhysics(allowImplicitScrolling: widget.allowImplicitScrolling).applyTo(
          widget.pageSnapping
              ? _kPagePhysics.applyTo(
                  widget.physics ?? widget.scrollBehavior?.getScrollPhysics(context),
                )
              : widget.physics ?? widget.scrollBehavior?.getScrollPhysics(context),
        );
    final scrollable = Scrollable(
      dragStartBehavior: widget.dragStartBehavior,
      axisDirection: axisDirection,
      controller: _controller,
      physics: physics,
      restorationId: widget.restorationId,
      hitTestBehavior: widget.hitTestBehavior,
      scrollBehavior:
          widget.scrollBehavior ?? ScrollConfiguration.of(context).copyWith(scrollbars: false),
      viewportBuilder: (BuildContext context, ViewportOffset position) {
        return Viewport(
          cacheExtent: widget.allowImplicitScrolling ? 1.0 : 0.0,
          cacheExtentStyle: CacheExtentStyle.viewport,
          axisDirection: axisDirection,
          offset: position,
          clipBehavior: widget.clipBehavior,
          slivers: <Widget>[
            SliverFillViewport(
              viewportFraction: _controller.viewportFraction,
              delegate: widget.childrenDelegate,
              padEnds: widget.padEnds,
            ),
          ],
        );
      },
    );
    return NotificationListener<ScrollNotification>(
      onNotification: (ScrollNotification notification) {
        // Handle page change callback
        if (notification.depth == 0 &&
            widget.onPageChanged != null &&
            notification is ScrollUpdateNotification) {
          final PageMetrics metrics = notification.metrics as PageMetrics;
          final int currentPage = metrics.page!.round();
          if (currentPage != _lastReportedPage) {
            _lastReportedPage = currentPage;
            widget.onPageChanged!(currentPage);
          }
        }
        // Handle nested scroll notifications
        return _handleNotification(context, notification);
      },
      child: WrapperKeepAlive(
        wantKeepAlive: widget.wantKeepAlive,
        child: _OverscrollScrollable.from(scrollable),
      ),
    );
  }
}
