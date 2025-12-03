import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/presentation/state_controller/deck/deck_card_state.dart';
import 'package:wistiq_project/presentation/view/deck/widgets/deck_appbar.dart';
import 'package:wistiq_project/presentation/state_controller/deck/deck_controller.dart';
import 'package:wistiq_project/presentation/view/deck/widgets/tag_card.dart';
import 'package:wistiq_project/presentation/view/deck/widgets/word_card.dart';
import 'package:wistiq_project/presentation/view/study_selection/study_selection.dart';
import 'package:wistiq_project/presentation/view/deck/widgets/deck_header.dart';
import 'package:wistiq_project/presentation/view/deck/widgets/deck_stats.dart';
import 'package:wistiq_project/presentation/view/deck/widgets/deck_filter_bar.dart';
import 'package:wistiq_project/presentation/view/deck/widgets/create_card_button.dart';
import 'package:wistiq_project/presentation/state_controller/selection/card_selection_controller.dart';

class DeckPage extends ConsumerWidget {
  const DeckPage({super.key, required this.deckId, required this.wtqClassId});

  final int deckId;
  final int wtqClassId;

  final double sizeBoxHeight = 20.0;
  final double buttonFontSize = 18;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final deckState = ref.watch(deckControllerProvider((deckId: deckId, wtqClassId: wtqClassId)));
    final deckCardState = ref.watch(deckCardStateProvider(deckId));
    final selection = ref.watch(cardSelectionControllerProvider);
    final selectionNotifier = ref.read(cardSelectionControllerProvider.notifier);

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
                selectedIds:selection.toList()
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
              selection.isEmpty ? "Start All" : "Start (${selection.length})",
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
                        ...data.map(
                          (e) {
                            final isSelected = selection.contains(e.id);
                            return WordCard(
                              font: e.font,
                              back: e.back,
                              cardColor: Colors.white,
                              isFavorite: e.isFavorite,
                              isSelected: isSelected,
                              onLongPress: () => selectionNotifier.toggle(e.id),
                              onTap: () {
                                if (selection.isNotEmpty) {
                                  selectionNotifier.toggle(e.id);
                                }
                              },
                            );
                          },
                        ),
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
