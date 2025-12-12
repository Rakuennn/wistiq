import 'package:flutter/widgets.dart';

enum NestedPageDirection { previous, next }

class NestedPageNotification extends Notification {
  const NestedPageNotification({required this.direction});

  final NestedPageDirection direction;
}
