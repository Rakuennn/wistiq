import 'package:flutter/material.dart';

class TagCard extends StatelessWidget {
  final String text;
  const TagCard({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 28,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(8)),
        border: Border.all(color: Colors.white),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 6, right: 6),
        child: Center(child: Text(text)),
      ),
    );
  }
}
