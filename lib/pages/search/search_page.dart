import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: const Color.fromARGB(123, 110, 110, 110),
                  borderRadius: BorderRadius.all(Radius.circular(24)),
                ),
                child: Center(child: Text("Search")),
              ),
            ),
            IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          ],
        ),
      ),
      body: SafeArea(child: ListView()),
    );
  }
}
