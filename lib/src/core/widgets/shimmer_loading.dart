import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

abstract class ShimmerGradient {
  static const LinearGradient shimmerGradient = LinearGradient(
    colors: [Color(0xFFEBEBF4), Color(0xFFF4F4F4), Color(0xFFEBEBF4)],
    stops: [0.1, 0.3, 0.4],
    begin: Alignment(-1.0, -0.3),
    end: Alignment(1.0, 0.3),
    tileMode: TileMode.clamp,
  );
}

class ShimmerLoading extends HookWidget {
  const ShimmerLoading({
    super.key,
    required this.child,
    this.gradient = ShimmerGradient.shimmerGradient,
  });

  final Widget child;
  final LinearGradient gradient;

  @override
  Widget build(BuildContext context) {
    final animationController = useAnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: useSingleTickerProvider(),
    )..repeat(reverse: true);

    final animation = Tween<double>(begin: 0, end: 1).animate(animationController);

    return ShaderMask(
      blendMode: BlendMode.srcATop,
      shaderCallback: (bounds) {
        return gradient.createShader(bounds);
      },
      child: FadeTransition(opacity: animation, child: child),
    );
  }
}
