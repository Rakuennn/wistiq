import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/src/core/widgets/slide_animation.dart';
import 'package:wistiq_project/src/presentation/state_controller/deck/deck_card_state.dart';
import 'package:wistiq_project/src/presentation/state_controller/deck/deck_controller.dart';
import 'package:wistiq_project/src/presentation/state_controller/deck/deck_page_state.dart';
import 'package:wistiq_project/src/presentation/state_controller/selection/card_selection_controller.dart';
import 'package:wistiq_project/src/presentation/view/deck/widgets/_deck_widgets.dart';
import 'package:wistiq_project/src/presentation/view/study_selection/study_selection.dart';

class DeckPage extends HookConsumerWidget {
  const DeckPage({super.key, required this.deckId, required this.wtqClassId});

  final int deckId;
  final int wtqClassId;

  final double sizeBoxHeight = 20.0;
  final double buttonFontSize = 18;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final deckState = ref.watch(deckPageStateProvider((deckId: deckId, wtqClassId: wtqClassId)));
    final deckCardState = ref.watch(deckCardStateProvider(deckId));
    final selection = useCardSelection();
    final cardSelectedIds = selection.selectedIds;

    return Scaffold(
      appBar: const DeckAppbar(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          final deckName = deckState.value?.deckName ?? "";
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => StudySelection(
                title: deckName,
                deckId: deckId,
                selectedIds: cardSelectedIds.toList(),
              ),
            ),
          );
        },
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        label: SizedBox(
          width: 200,
          child: Center(
            child: Text(
              cardSelectedIds.isEmpty ? "Start All" : "Start (${cardSelectedIds.length})",
              style: TextStyle(fontSize: buttonFontSize),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 16, right: 16),
          child: deckState.when(
            skipLoadingOnReload: true,
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stackTrace) => Center(child: Text(error.toString())),
            data: (deckData) {
              return ListView(
                children: [
                  DeckHeader(deckData: deckData, deckId: deckId, wtqClassId: wtqClassId),
                  SizedBox(height: sizeBoxHeight),

                  TagCard(deckId: deckId),

                  SizedBox(height: sizeBoxHeight),
                  DeckStats(deckId: deckId),

                  SizedBox(height: sizeBoxHeight),
                  const DeckFilterBar(),

                  CreateCardButton(deckId: deckId),

                  deckCardState.when(
                    skipLoadingOnReload: true,
                    loading: () => const Center(child: CircularProgressIndicator()),
                    error: (error, stackTrace) => Center(child: Text(error.toString())),
                    data: (data) => Column(
                      children: [
                        ...data.map((e) {
                          final isSelected = cardSelectedIds.contains(e.id);
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: SlidableItem(
                              key: ValueKey(e.id),
                              maxSlide: 65,
                              action: DeleteSlideAction(
                                padding: const EdgeInsets.all(4.0),
                                borderRadius: BorderRadius.circular(25),
                                onTap: () => ref
                                    .read(deckControllerProvider(deckId).notifier)
                                    .deleteCardAndCardDeck(e.id),
                              ),
                              child: WordCard(
                                font: e.font,
                                back: e.back,
                                cardColor: Colors.white,
                                isFavorite: e.isFavorite,
                                isSelected: isSelected,
                                onLongPress: () => selection.toggle(e.id),
                                onTap: () {
                                  if (cardSelectedIds.isNotEmpty) {
                                    selection.toggle(e.id);
                                  }
                                },
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                  const SizedBox(height: 80),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
