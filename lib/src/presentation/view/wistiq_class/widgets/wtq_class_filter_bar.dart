import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/presentation/state_controller/wistiq_class/wtq_deck_enrollment_state.dart';

class WtqClassFilterBar extends ConsumerWidget {
  const WtqClassFilterBar({super.key, required this.wtqClassId});

  final int wtqClassId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wtqDeckEnrollViewModel = ref.watch(deckEnrollmentStateProvider(wtqClassId));
    final decks = wtqDeckEnrollViewModel.value ?? [];
    final totalDecks = decks.length;
    final favoriteDecks = decks.where((d) => d.isFavorite).length;

    return Column(
      children: [
        Container(
          width: 319,
          height: 36.99,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(24)),
            color: const Color.fromARGB(83, 206, 206, 206),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [Text("All ($totalDecks) "), Text("Favorite ($favoriteDecks)")],
          ),
        ),
        SizedBox(
          width: 320,
          height: 37,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [IconButton(icon: Icon(Icons.sort), onPressed: () {})],
          ),
        ),
      ],
    );
  }
}
