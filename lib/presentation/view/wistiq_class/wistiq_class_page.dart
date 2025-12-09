import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/presentation/state_controller/wistiq_class/wtq_deck_enrollment_state.dart';
import 'package:wistiq_project/presentation/state_controller/wistiq_class/wtq_page_state.dart';
import 'package:wistiq_project/core/widgets/dashed_border.dart';
import 'package:wistiq_project/presentation/view/wistiq_class/widgets/status_card.dart';
import 'package:wistiq_project/presentation/view/wistiq_class/widgets/tag_card.dart';
import 'package:wistiq_project/presentation/view/wistiq_class/widgets/wistiq_deck_card.dart';

class WistiqClassPage extends HookConsumerWidget {
  const WistiqClassPage({super.key, required this.wtqClassId});

  final int wtqClassId;
  final double sizeBoxHeight = 20.0;
  final double classNameSize = 18.0;
  final double authorNameSize = 16.0;
  final double classIconSize = 80;
  final double buttonFontSize = 18;
  final double tagGap = 4;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wtqPageState = ref.watch(wtqPageStateProvider(wtqClassId));
    final wtqDeckEnrollViewModel = ref.watch(deckEnrollmentStateProvider(wtqClassId));
    final newDeckNameCtrl = useTextEditingController();
    final decks = wtqDeckEnrollViewModel.value ?? [];
    final newCount = decks.fold<int>(0, (sum, item) => sum + item.newCount);
    final learningCount = decks.fold<int>(0, (sum, item) => sum + item.learningCount);
    final reviewCount = decks.fold<int>(0, (sum, item) => sum + item.reviewCount);
    final totalDecks = decks.length;
    final favoriteDecks = decks.where((d) => d.isFavorite).length;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Row(
          children: [
            Spacer(),
            IconButton(icon: const Icon(Icons.calendar_month), onPressed: () {}),
            IconButton(icon: const Icon(Icons.search), onPressed: () {}),
            IconButton(icon: const Icon(Icons.more_horiz), onPressed: () {}),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        label: SizedBox(
          width: 200,
          child: Center(
            child: Text("Start (30)", style: TextStyle(fontSize: buttonFontSize)),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 16, right: 16),
          child: wtqPageState.when(
            skipLoadingOnReload: true,
            error: (e, s) => Scaffold(body: Center(child: Text('fail to fetch Wistiq Class: $e'))),
            loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
            data: (data) => ListView(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Icon(Icons.layers_outlined, color: Colors.white, size: classIconSize),
                    ),
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(data.className, style: TextStyle(fontSize: classNameSize)),
                          Text(data.authorName, style: TextStyle(fontSize: authorNameSize)),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () =>
                          ref.read(wtqPageStateProvider(wtqClassId).notifier).toggleFavorite(),
                      icon: Icon(data.isFavorite ? Icons.star : Icons.star_border),
                    ),
                  ],
                ),
                TagCard(data.wtqClassId),
                SizedBox(height: sizeBoxHeight),
                Row(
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
                    children: [Text("All ($totalDecks) "), Text("Favorite ($favoriteDecks)")],
                  ),
                ),
                SizedBox(
                  width: 320,
                  height: 37,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(icon: Icon(Icons.sort), onPressed: () {}),
                    ], //TODO load actual sort
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: GestureDetector(
                    onTap: () {
                      newDeckNameCtrl.clear();
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: const Text("Create Deck"),
                            content: TextField(
                              controller: newDeckNameCtrl,
                              decoration: const InputDecoration(
                                border: OutlineInputBorder(),
                                labelText: "Deck Name",
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text("Cancel"),
                              ),
                              TextButton(
                                onPressed: () {
                                  final name = newDeckNameCtrl.text.trim();

                                  ref
                                      .read(deckEnrollmentStateProvider(wtqClassId).notifier)
                                      .createDeck(deckName: name);
                                  Navigator.pop(context);
                                },
                                child: const Text("Create"),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: Container(
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(25)),
                      ),
                      width: 336,
                      height: 112,
                      child: DashedBorder(
                        dashArray: const [8, 4],
                        child: Center(child: Icon(Icons.add)),
                      ),
                    ),
                  ),
                ),
                wtqDeckEnrollViewModel.when(
                  skipLoadingOnReload: true,
                  error: (e, s) =>
                      Scaffold(body: Center(child: Text('fail to fetch Wistiq Deck: $e'))),
                  loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
                  data: (data) => Column(
                    children: [
                      ...data.map(
                        (e) => WistiqDeckCard(deckData: e, wtqClassId: wtqClassId),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
