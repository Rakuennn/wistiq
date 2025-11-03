import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DeckAppbar extends StatelessWidget implements PreferredSizeWidget {
  const DeckAppbar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      title: Row(
        children: [
          Spacer(),
          IconButton(icon: const Icon(Icons.calendar_month), onPressed: () {}),
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(
            icon: const Icon(Icons.more_horiz),
            onPressed: () async => await showModalBottomSheet(
              context: context,
              builder: (ctx) => SizedBox(
                width: double.infinity,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      CupertinoButton(
                        alignment: Alignment.centerLeft,
                        onPressed: () {},
                        child: Row(
                          children: [
                            Icon(Icons.folder_open_outlined),
                            SizedBox(width: 16),
                            Text("New Deck"),
                          ],
                        ),
                      ),
                      CupertinoButton(
                        alignment: Alignment.centerLeft,
                        onPressed: () {},
                        child: Row(
                          children: [
                            Icon(Icons.settings_outlined),
                            SizedBox(width: 16),
                            Text("Setting"),
                          ],
                        ),
                      ),
                      CupertinoButton(
                        alignment: Alignment.centerLeft,
                        onPressed: () {},
                        child: Row(
                          children: [
                            Icon(Icons.edit_outlined),
                            SizedBox(width: 16),
                            Text("Edit Class"),
                          ],
                        ),
                      ),
                      CupertinoButton(
                        alignment: Alignment.centerLeft,
                        onPressed: () {},
                        child: Row(
                          children: [
                            Icon(Icons.delete_outline),
                            SizedBox(width: 16),
                            Text("Delete Class"),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
