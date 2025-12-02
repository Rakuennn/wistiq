import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/presentation/view/study_selection/widgets/menu_card.dart';

class StudySelection extends ConsumerWidget {
  const StudySelection({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Row(
          children: [
            Spacer(),
            Text(title),
            Spacer(),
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
              MenuCard(title: "Flashcard", icon: Icons.style_outlined, onTap: () {}),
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
