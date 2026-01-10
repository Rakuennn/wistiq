import 'package:flutter/material.dart';

class WordCard extends StatelessWidget {
  final String front;
  final String back;
  final Color cardColor;
  final bool isSelected;
  final bool isFavorite;
  final VoidCallback? onLongPress;
  final VoidCallback? onTap;

  const WordCard({
    super.key,
    required this.front,
    required this.back,
    required this.cardColor,
    this.isFavorite = false,
    this.isSelected = false,
    this.onLongPress,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: onLongPress,
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          border: Border.all(
            color: isSelected ? Colors.blue : cardColor,
            width: isSelected ? 3.0 : 1.0,
          ),
          borderRadius: BorderRadius.all(Radius.circular(25)),
        ),
        width: 336,
        height: 71,
        child: Padding(
          padding: const EdgeInsets.only(left: 24.0, right: 24.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [Text(front), Text(back)],
              ),
              Icon(Icons.star_border),
            ],
          ),
        ),
      ),
    );
  }
}
