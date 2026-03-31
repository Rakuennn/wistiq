import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:wistiq_project/src/core/utils/screen_util.dart';

class SlideAnimation extends HookWidget {
  final Widget child;
  final double maxSlide;

  const SlideAnimation({super.key, required this.child, this.maxSlide = 100});

  @override
  Widget build(BuildContext context) {
    final controller = useAnimationController(
      duration: const Duration(milliseconds: 300),
    );

    return GestureDetector(
      onHorizontalDragUpdate: (details) {
        controller.value -= details.primaryDelta! / maxSlide;
      },
      onHorizontalDragEnd: (details) {
        if (controller.value > 0.5) {
          controller.forward();
        } else {
          controller.reverse();
        }
      },
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, child) {
          return Transform.translate(
            offset: Offset(-maxSlide * controller.value, 0),
            child: child,
          );
        },
        child: child,
      ),
    );
  }
}

class SlidableItem extends StatelessWidget {
  const SlidableItem({
    super.key,
    required this.action,
    required this.child,
    this.maxSlide = 100,
  });

  final Widget action;
  final Widget child;
  final double maxSlide;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(child: action),
        ClipRRect(
          borderRadius: BorderRadius.zero,
          child: SlideAnimation(maxSlide: maxSlide, child: child),
        ),
      ],
    );
  }
}

class DeleteSlideAction extends StatelessWidget {
  const DeleteSlideAction({
    super.key,
    required this.onTap,
    this.borderRadius = const BorderRadius.all(Radius.zero),
    this.padding = const EdgeInsets.all(0),
    this.iconSize = 24,
  });
  final BorderRadiusGeometry borderRadius;
  final EdgeInsetsGeometry padding;
  final VoidCallback onTap;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          alignment: Alignment.centerRight,
          padding: EdgeInsets.only(right: 20.w),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 134, 47, 41),
            borderRadius: borderRadius,
          ),
          child: Icon(Icons.delete, color: Colors.white, size: iconSize),
        ),
      ),
    );
  }
}
