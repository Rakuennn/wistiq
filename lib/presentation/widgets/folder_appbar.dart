import 'package:flutter/material.dart';
import 'package:wistiq_project/presentation/view/search/search_page.dart';

class FolderAppbar extends StatelessWidget implements PreferredSizeWidget {
  const FolderAppbar({
    super.key,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  
  @override
  Widget build(BuildContext context) {
    return AppBar(
    title: Row(
      children: [
        Text("Class"),
        Spacer(),
        IconButton(icon: const Icon(Icons.calendar_month), onPressed: () {}),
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
        );
  }
}
