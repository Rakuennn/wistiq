import 'package:flutter/material.dart';
import 'package:wistiq_project/resources/theme/app_sizes.dart';
import 'package:wistiq_project/src/presentation/folder/widget/card/folder_card_create_dialog.dart';
import 'package:wistiq_project/src/presentation/folder/widget/collection/folder_collection_create_dialog.dart';
import 'package:wistiq_project/src/presentation/folder/widget/deck/folder_deck_create_dialog.dart';
import 'package:wistiq_project/src/core/utils/screen_util.dart';

class FolderAppBar extends StatelessWidget implements PreferredSizeWidget {
  final TabController? tabController;

  const FolderAppBar({super.key, this.tabController});

  static final double _tabHeight = 40.h;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Stack(
        alignment: Alignment.center,
        children: [
          const Center(child: Text("Folder")),
          Align(
            alignment: Alignment.centerRight,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(icon: const Icon(Icons.search), onPressed: () {}),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    modalBottomSheet(context);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(_tabHeight),
        child: ClipRRect(
          borderRadius: AppSizes.kRadiusMd,
          child: Container(
            height: _tabHeight,
            padding: AppSizes.kPaddH28,
            child: TabBar(
              controller: tabController,
              indicatorSize: TabBarIndicatorSize.tab,
              tabs: [
                Tab(text: "Collection"),
                Tab(text: "Deck"),
                Tab(text: "Card"),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> modalBottomSheet(BuildContext context) async {
    return showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(borderRadius: AppSizes.kRadiusXl),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: Colors.grey[600],
                  borderRadius: AppSizes.kRadiusSm,
                ),
              ),
              SizedBox(height: AppSizes.kSpacingMd),
              ListTile(
                leading: Icon(Icons.menu_book),
                title: Text('New Collection', style: Theme.of(context).textTheme.bodyLarge),
                dense: true,
                onTap: () => showDialog(
                  context: context,
                  builder: (context) => const FolderCollectionCreateDialog(),
                ),
              ),
              ListTile(
                leading: Icon(Icons.copy_all),
                title: Text('New Deck', style: Theme.of(context).textTheme.bodyLarge),
                dense: true,
                onTap: () => showDialog(
                  context: context,
                  builder: (context) => const FolderDeckCreateDialog(),
                ),
              ),
              ListTile(
                leading: Icon(Icons.crop_7_5),
                title: Text('New Card', style: Theme.of(context).textTheme.bodyLarge),
                dense: true,
                onTap: () => showDialog(
                  context: context,
                  builder: (context) => const FolderCardCreateDialog(),
                ),
              ),

              SizedBox(height: AppSizes.kSpacingXl),
            ],
          ),
        );
      },
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + _tabHeight);
}
