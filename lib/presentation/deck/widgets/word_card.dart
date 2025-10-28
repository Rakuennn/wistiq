import 'package:flutter/material.dart';

class WordCard extends StatelessWidget {
  final String word;
  final String meaning;
  final Color cardColor;
  final bool isFavorite;

  const WordCard({
    super.key,
    required this.word,
    required this.meaning,
    required this.cardColor,
    this.isFavorite = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(8),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: cardColor),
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
                children: [Text(word), Text(meaning)],
              ),
              Icon(Icons.star_border),
            ],
          ),
        ),
      ),
    );
  }
}
