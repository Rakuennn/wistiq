import 'package:flutter/material.dart';

class DeckFilterBar extends StatelessWidget {
  const DeckFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 319,
          height: 36.99,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(24)),
            color: const Color.fromARGB(83, 206, 206, 206),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [Text("All (12) "), Text("Favorite (1)")],
          ),
        ),
        SizedBox(
          width: 320,
          height: 37,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [IconButton(icon: const Icon(Icons.sort), onPressed: () {})],
          ),
        ),
      ],
    );
  }
}
