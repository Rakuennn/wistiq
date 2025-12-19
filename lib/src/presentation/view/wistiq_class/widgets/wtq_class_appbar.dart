import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class WtqClassAppbar extends StatelessWidget implements PreferredSizeWidget {
  const WtqClassAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: BackButton(
        onPressed: () => context.pop(),
      ),
      title: Row(
        children: [
          const Spacer(),
          IconButton(icon: const Icon(Icons.calendar_month), onPressed: () {}),
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.more_horiz), onPressed: () {}),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
