import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/resources/gen/assets.gen.dart';
import 'package:wistiq_project/presentation/view/deck/widgets/deck_appbar.dart';
import 'package:wistiq_project/core/widgets/dashed_border.dart';
import 'package:wistiq_project/presentation/state_controller/deck/deck_controller.dart';
import 'package:wistiq_project/presentation/view/deck/widgets/status_card.dart';
import 'package:wistiq_project/presentation/view/deck/widgets/tag_card.dart';
import 'package:wistiq_project/presentation/view/deck/widgets/word_card.dart';

class DeckPage extends ConsumerWidget {
  const DeckPage({super.key, required this.deckId, required this.wtqClassId});

  final int deckId;
  final int wtqClassId;

  final double sizeBoxHeight = 20.0;
  final double deckNameSize = 18.0;
  final double authorNameSize = 16.0;
  final double deckIconSize = 80;
  final double buttonFontSize = 18;
  final double tagGap = 4;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final deckState = ref.watch(deckControllerProvider((deckId: deckId, wtqClassId: wtqClassId)));

    return Scaffold(
      appBar: DeckAppbar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 16, right: 16),
          child: deckState.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stackTrace) => Center(child: Text(error.toString())),
            data: (deckData) => ListView(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Assets.icons.navButtomIcons.decksOutlineIcon.svg(
                        colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                        width: deckIconSize,
                        height: deckIconSize,
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(deckData.deckName, style: TextStyle(fontSize: deckNameSize)),
                          Text(deckData.authorName, style: TextStyle(fontSize: authorNameSize)),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => ref
                          .read(
                            deckControllerProvider((
                              deckId: deckId,
                              wtqClassId: wtqClassId,
                            )).notifier,
                          )
                          .toggleFavorite(),
                      icon: Icon(deckData.isFavorite ? Icons.star : Icons.star_border),
                    ),
                  ],
                ),
                SizedBox(height: sizeBoxHeight),
                Padding(
                  padding: const EdgeInsets.only(left: 10, right: 10),
                  child: Row(
                    children: [
                      TagCard(text: "tag1"),
                      SizedBox(width: tagGap),
                      TagCard(text: "tag1"),
                      SizedBox(width: tagGap),
                      TagCard(text: "tag1"),
                      SizedBox(width: tagGap),
                      GestureDetector(
                        child: Container(
                          height: 28,
                          width: 48,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(8)),
                            border: Border.all(color: Colors.white),
                          ),
                          child: Center(child: Icon(Icons.add)),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: sizeBoxHeight),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    StatusCard(number: 100, status: "New", borderColor: Colors.white),
                    StatusCard(
                      number: 75,
                      status: "Learning",
                      borderColor: Color.fromARGB(197, 255, 247, 135),
                    ),
                    StatusCard(
                      number: 25,
                      status: "Review",
                      borderColor: const Color.fromARGB(255, 132, 255, 138),
                    ),
                  ],
                ),
                SizedBox(height: sizeBoxHeight),
                Container(
                  width: 319,
                  height: 36.99,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(24)),
                    color: const Color.fromARGB(83, 206, 206, 206),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [Text("All (12) "), Text("Favorite (1)")],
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
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Container(
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(25)),
                    ),
                    width: 336,
                    height: 71,
                    child: DashedBorder(
                      dashArray: const [8, 4],
                      child: Center(child: Icon(Icons.add)),
                    ),
                  ),
                ),
                WordCard(word: '', meaning: '', cardColor: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
