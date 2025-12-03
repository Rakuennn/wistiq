import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/presentation/view/flash_card/flash_card_page.dart';
import 'package:wistiq_project/presentation/view/study_selection/widgets/menu_card.dart';

class StudySelection extends ConsumerStatefulWidget {
  const StudySelection({
    super.key,
    required this.title,
    required this.deckId,
    required this.selectedIds,
  });

  final String title;
  final int deckId;
  final List<int>? selectedIds;

  @override
  ConsumerState<StudySelection> createState() => _StudySelectionState();
}

class _StudySelectionState extends ConsumerState<StudySelection> {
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
            Text(widget.title),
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
                  Navigator.push(context, MaterialPageRoute(builder: (context) => FlashCardPage(title:widget.title)));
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
