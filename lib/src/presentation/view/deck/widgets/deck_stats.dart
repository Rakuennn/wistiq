import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/models/enum/card_status.dart';
import 'package:wistiq_project/src/presentation/state_controller/deck/deck_card_state.dart';
import 'package:wistiq_project/src/presentation/view/deck/widgets/status_card.dart';

class DeckStats extends ConsumerWidget {
  const DeckStats({super.key, required this.deckId});

  final int deckId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final deckCardState = ref.watch(deckCardStateProvider(deckId));

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        StatusCard(
          number:
              deckCardState.value?.where((element) => element.status == CardStatus.NEW).length ?? 0,
          status: "New",
          borderColor: Colors.white,
        ),
        StatusCard(
          number:
              deckCardState.value
                  ?.where((element) => element.status == CardStatus.LEARNING)
                  .length ??
              0,
          status: "Learning",
          borderColor: const Color.fromARGB(197, 255, 247, 135),
        ),
        StatusCard(
          number:
              deckCardState.value
                  ?.where((element) => element.status == CardStatus.REVIEWED)
                  .length ??
              0,
          status: "Review",
          borderColor: const Color.fromARGB(255, 132, 255, 138),
        ),
      ],
    );
  }
}
