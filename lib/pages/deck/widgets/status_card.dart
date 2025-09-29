import 'package:flutter/material.dart';

class StatusCard extends StatelessWidget {
  final int number;
  final String status;
  final Color borderColor;
  const StatusCard({
    super.key,
    required this.number,
    required this.status,
    required this.borderColor,
  });

  final double fontSizeNumber = 24;
  final double fontSizeStatus = 18;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 92,
      width: 106,
      decoration: BoxDecoration(
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.all(Radius.circular(24)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text("$number", style: TextStyle(fontSize: fontSizeNumber)),
          Text(status, style: TextStyle(fontSize: fontSizeStatus)),
        ],
      ),
    );
  }
}