import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/presentation/state_controller/folder/folder_page_controller.dart';
import 'package:wistiq_project/presentation/view/search/search_page.dart';

class FolderAppbar extends ConsumerStatefulWidget implements PreferredSizeWidget {
  const FolderAppbar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  ConsumerState<FolderAppbar> createState() => _FolderAppbarState();
}

class _FolderAppbarState extends ConsumerState<FolderAppbar> {
  late final TextEditingController _newClassNameCtrl;

  @override
  void initState() {
    super.initState();
    _newClassNameCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _newClassNameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final folderNotifier = ref.read(folderPageControllerProvider.notifier);

    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      title: Row(
        children: [
          const Text("Class"),
          const Spacer(),
          IconButton(icon: const Icon(Icons.calendar_month), onPressed: () {}),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const SearchPage()));
            },
          ),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              _newClassNameCtrl.clear();
              showDialog(
                context: context,
                builder: (BuildContext context) => AlertDialog(
                  title: const Text('New Class'),
                  content: TextField(
                    controller: _newClassNameCtrl,
                    decoration: const InputDecoration(hintText: "Enter class name"),
                  ),
                  actions: <Widget>[
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () async {
                        final name = _newClassNameCtrl.text.trim();
                        await folderNotifier.createNewWTQClass(name);
                        if (context.mounted) {
                          Navigator.of(context).pop();
                        }
                      },
                      child: const Text('Save'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
