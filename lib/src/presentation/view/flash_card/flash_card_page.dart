import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/src/core/models/enum/flash_card_rating.dart';
import 'package:wistiq_project/src/presentation/state/flash_card/flash_card_session_controller.dart';

@RoutePage()
class FlashCardPage extends HookConsumerWidget {
  const FlashCardPage({
    super.key,
    required this.title,
    @PathParam.inherit('deckId') required this.deckId,
    required this.selectedIds,
  });

  final String title;
  final int deckId;
  final List<int> selectedIds;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessionState = ref.watch(
      flashCardSessionControllerProvider((cardIds: selectedIds, deckId: deckId)),
    );
    final controller = ref.read(
      flashCardSessionControllerProvider((cardIds: selectedIds, deckId: deckId)).notifier,
    );

    return sessionState.when(
      data: (data) {
        if (data.isFinished) {
          return Scaffold(
            appBar: AppBar(title: Text("Summary")),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Session Complete!", style: TextStyle(fontSize: 24)),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text("Back to Deck"),
                  ),
                ],
              ),
            ),
          );
        }

        final currentCard = data.currentCard;
        if (currentCard == null) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }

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
            child: Column(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 24, bottom: 24, left: 36, right: 36),
                    child: GestureDetector(
                      onTap: controller.flip,
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 44, 44, 44),
                          borderRadius: BorderRadius.all(Radius.circular(24)),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(61, 158, 158, 158),
                                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Row(
                                  children: [
                                    Icon(Icons.star_border),
                                    Spacer(),
                                    Text("${data.currentIndex + 1}/${data.cards.length}"),
                                    Spacer(),
                                    Icon(Icons.edit),
                                  ],
                                ),
                              ),
                            ),
                            Expanded(
                              child: Stack(
                                children: [
                                  Center(
                                    child: Text(
                                      currentCard.front,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 28,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 20.0,
                                    left: 20.0,
                                    child: Text(
                                      "Q",
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (data.isFlipped) ...[
                              Divider(color: Colors.white, endIndent: 20, indent: 20),
                              Expanded(
                                child: Stack(
                                  children: [
                                    Center(
                                      child: Text(
                                        currentCard.back,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 28,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      top: 20.0,
                                      left: 20.0,
                                      child: Text(
                                        "A",
                                        style: TextStyle(
                                          color: Colors.grey[600],
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                if (data.isFlipped)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildRatingButton(
                          color: Colors.red,
                          label: "Again",
                          onTap: () => controller.rateCard(FlashCardRating.again),
                        ),
                        _buildRatingButton(
                          color: Colors.white,
                          label: "Unsure",
                          onTap: () => controller.rateCard(FlashCardRating.unsure),
                        ),
                        _buildRatingButton(
                          color: Colors.green,
                          label: "Good",
                          onTap: () => controller.rateCard(FlashCardRating.good),
                        ),
                        _buildRatingButton(
                          color: Colors.purple,
                          label: "Mastered",
                          onTap: () => controller.rateCard(FlashCardRating.mastered),
                        ),
                      ],
                    ),
                  )
                else
                  SizedBox(height: 80),
              ],
            ),
          ),
        );
      },
      error: (error, stackTrace) => Scaffold(body: Center(child: Text("Error: $error"))),
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
    );
  }

  Widget _buildRatingButton({
    required Color color,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          SizedBox(height: 4),
          Text(label),
        ],
      ),
    );
  }
}
