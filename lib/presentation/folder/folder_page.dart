import 'package:flutter/material.dart';
import 'package:wistiq_project/presentation/class/class_page.dart';
import 'package:wistiq_project/presentation/search/search_page.dart';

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

class WistiqClassCard extends StatelessWidget {
  final String title;
  final void Function() onTap;

  const WistiqClassCard({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Material(
        child: InkWell(
          onTap: onTap,
          splashFactory: InkRipple.splashFactory,
          borderRadius: BorderRadius.all(Radius.circular(25)),
          child: Ink(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(25)),
              border: Border.fromBorderSide(BorderSide(color: Colors.white)),
            ),
            width: 336,
            height: 112,
            child: Row(
              children: [
                Expanded(child: Icon(Icons.book, color: Colors.white)),
                SizedBox(width: 30),
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: <Widget>[
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title, style: TextStyle(fontSize: 18)),
                          Text('30  Cards', style: TextStyle(fontSize: 16)),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [SizedBox(height: 10), Icon(Icons.star_border)],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
