import 'package:flutter/material.dart';
import 'package:wistiq_project/presentation/view/class/class_page.dart';
import 'package:wistiq_project/presentation/view/folder/widget/wistiq_class_card.dart';
import 'package:wistiq_project/presentation/view/search/search_page.dart';

class FolderPage extends StatelessWidget {
  const FolderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text("Class"),
            Spacer(),
            IconButton(
              icon: const Icon(Icons.calendar_month),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SearchPage()),
                );
              },
            ),
            IconButton(icon: const Icon(Icons.add), onPressed: () {}),
          ],
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListView(
            children: [
              WistiqClassCard(
                title: "Class Name",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (context) => const ClassPage(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}