import 'package:flutter/material.dart';

class DashedBorder extends StatelessWidget {
  final double radius;
  final double strokeWidth;
  final List<double> dashArray;
  final Color color;
  final Widget child;

  const DashedBorder({
    super.key,
    required this.child,
    this.radius = 25,
    this.strokeWidth = 1.5,
    this.dashArray = const [8, 4],
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      foregroundPainter: _DashedRRectPainter(
        radius: radius,
        strokeWidth: strokeWidth,
        dashArray: dashArray,
        color: color,
      ),
      child: child,
    );
  }
}

class _DashedRRectPainter extends CustomPainter {
  final double radius, strokeWidth;
  final List<double> dashArray;
  final Color color;

  _DashedRRectPainter({
    required this.radius,
    required this.strokeWidth,
    required this.dashArray,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size, Radius.circular(radius),
    );
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..color = color;
    final path = Path()..addRRect(rrect);
    final pm = path.computeMetrics().first;
    double distance = 0;
    int i = 0;
    while (distance < pm.length) {
      final len = dashArray[i % dashArray.length];
      final double next = (distance + len).clamp(0, pm.length);
      if (i.isEven) {
        canvas.drawPath(pm.extractPath(distance, next), paint);
      }
      distance = next;
      i++;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
