import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:wistiq_project/src/presentation/routing/router.gr.dart';
import 'package:wistiq_project/src/presentation/view/study_selection/widgets/menu_card.dart';

@RoutePage()
class StudySelectionPage extends StatelessWidget {
  const StudySelectionPage({
    super.key,
    required this.title,
    @PathParam.inherit('deckId') required this.deckId,
    required this.selectedIds,
  });

  final String title;
  final int deckId;
  final List<int> selectedIds;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Row(
          children: [
            const Spacer(),
            Text(title),
            const Spacer(),
            IconButton(icon: const Icon(Icons.settings), onPressed: () {}),
          ],
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: GridView.count(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.8,
            children: [
              MenuCard(
                title: "Flashcard",
                icon: Icons.style_outlined,
                onTap: () {
                  context.router.push(
                    FlashCardRoute(title: title, selectedIds: selectedIds),
                  );
                },
              ),
              MenuCard(title: "Multiple Choice", icon: Icons.help_outline_rounded, onTap: () {}),
              MenuCard(title: "Test", icon: Icons.assignment_turned_in_outlined, onTap: () {}),
              MenuCard(title: "Create Story", icon: Icons.view_sidebar_outlined, onTap: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
