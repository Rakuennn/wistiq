import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/presentation/state_controller/wistiq_class/wtq_deck_enrollment_state.dart';
import 'package:wistiq_project/src/presentation/view/wistiq_class/widgets/status_card.dart';

class WtqClassStats extends ConsumerWidget {
  const WtqClassStats({super.key, required this.wtqClassId});

  final int wtqClassId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wtqDeckEnrollViewModel = ref.watch(deckEnrollmentStateProvider(wtqClassId));
    final decks = wtqDeckEnrollViewModel.value ?? [];

    final newCount = decks.fold<int>(0, (sum, item) => sum + item.newCount);
    final learningCount = decks.fold<int>(0, (sum, item) => sum + item.learningCount);
    final reviewCount = decks.fold<int>(0, (sum, item) => sum + item.reviewCount);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        StatusCard(number: newCount, status: "New", borderColor: Colors.white),
        StatusCard(
          number: learningCount,
          status: "Learning",
          borderColor: Color.fromARGB(197, 255, 247, 135),
        ),
        StatusCard(
          number: reviewCount,
          status: "Review",
          borderColor: const Color.fromARGB(255, 132, 255, 138),
        ),
      ],
    );
  }
}
