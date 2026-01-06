import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/src/core/widgets/nested_view_page/boundary_aware_tab_bar_view.dart';
import 'package:wistiq_project/src/presentation/state/folder/folder_controller.dart';
import 'package:wistiq_project/src/presentation/view/folder/widgets/tab_item.dart';
import 'package:wistiq_project/src/presentation/view/folder/widgets/folder_list_view.dart';

@RoutePage()
class FolderPage extends HookConsumerWidget {
  const FolderPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final folderNotifier = ref.read(folderControllerProvider.notifier);
    final newClassNameCtrl = useTextEditingController();

    return DefaultTabController(
      initialIndex: 0,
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
                  newClassNameCtrl.clear();
                  showDialog(
                    context: context,
                    builder: (BuildContext context) => AlertDialog(
                      title: const Text('New Class'),
                      content: TextField(
                        controller: newClassNameCtrl,
                        decoration: const InputDecoration(hintText: "Enter class name"),
                      ),
                      actions: <Widget>[
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () async {
                            final name = newClassNameCtrl.text.trim();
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
          child: BoundaryAwareTabBarView(
            children: [FolderListView(onlyFavorites: false), FolderListView(onlyFavorites: true)],
          ),
        ),
      ),
    );
  }
}
