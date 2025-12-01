import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/presentation/state_controller/folder/folder_page_controller.dart';
import 'package:wistiq_project/presentation/view/folder/folder_all_page.dart';
import 'package:wistiq_project/presentation/view/folder/folder_fav_page.dart';
import 'package:wistiq_project/presentation/view/folder/widgets/tab_item.dart';

class FolderTabBar extends ConsumerStatefulWidget {
  const FolderTabBar({super.key});

  @override
  ConsumerState<FolderTabBar> createState() => _FolderTabBarState();
}

class _FolderTabBarState extends ConsumerState<FolderTabBar> {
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
    return DefaultTabController(
      initialIndex: 1,
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          title: Row(
            children: [
              const Text("Class"),
              const Spacer(),
              IconButton(icon: const Icon(Icons.calendar_month), onPressed: () {}),
              IconButton(icon: const Icon(Icons.search), onPressed: () {}),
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
          centerTitle: true,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(40),
            child: ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(10)),
              child: Container(
                height: 40,
                margin: const EdgeInsets.symmetric(horizontal: 40),
                child: const TabBar(
                  indicatorSize: TabBarIndicatorSize.tab,
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.black54,
                  tabs: [
                    TabItem(title: 'All'),
                    TabItem(title: 'Favorite'),
                  ],
                ),
              ),
            ),
          ),
        ),
        body: SafeArea(
          child: TabBarView(
            children: [
              FolderAllPage(),
              FolderFavoritePage(),
            ],
          ),
        ),
      ),
    );
  }
}
