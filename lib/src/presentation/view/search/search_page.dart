import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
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
                padding: EdgeInsets.only(left: 8, right: 8, top: 4, bottom: 4),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(123, 110, 110, 110),
                  borderRadius: BorderRadius.all(Radius.circular(24)),
                ),
                child: Text("Search"),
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
