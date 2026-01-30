import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:wistiq_project/src/core/utils/keep_alive_wrapper.dart';
import 'package:wistiq_project/src/presentation/folder/widget/card/folder_card_body.dart';
import 'package:wistiq_project/src/presentation/folder/widget/collection/folder_collection_body.dart';
import 'package:wistiq_project/src/presentation/folder/widget/deck/folder_deck_body.dart';
import 'package:wistiq_project/src/presentation/folder/widget/folder_app_bar.dart';

@RoutePage()
class FolderPage extends HookWidget {
  const FolderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tabController = useTabController(initialLength: 3);
    return Scaffold(
      appBar: FolderAppBar(tabController: tabController),
      body: SafeArea(
        child: TabBarView(
          controller: tabController,
          children: [
            const KeepAliveWrapper(wantKeepAlive: true, child: FolderCollectionBody()),
            const KeepAliveWrapper(wantKeepAlive: true, child: FolderDeckBody()),
            const KeepAliveWrapper(wantKeepAlive: true, child: FolderCardBody()),
          ],
        ),
      ),
    );
  }
}
