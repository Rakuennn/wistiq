import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/enum/card_status.dart';
import 'package:wistiq_project/core/resources/gen/assets.gen.dart';
import 'package:wistiq_project/presentation/state_controller/deck/deck_card_state.dart';
import 'package:wistiq_project/presentation/view/deck/widgets/deck_appbar.dart';
import 'package:wistiq_project/core/widgets/dashed_border.dart';
import 'package:wistiq_project/presentation/state_controller/deck/deck_controller.dart';
import 'package:wistiq_project/presentation/view/deck/widgets/status_card.dart';
import 'package:wistiq_project/presentation/view/deck/widgets/tag_card.dart';
import 'package:wistiq_project/presentation/view/deck/widgets/word_card.dart';
import 'package:wistiq_project/presentation/view/study_selection/study_selection.dart';

class DeckPage extends ConsumerStatefulWidget {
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
  ConsumerState<DeckPage> createState() => _DeckPageState();
}

class _DeckPageState extends ConsumerState<DeckPage> {
  late final TextEditingController _fontCardCtrl;
  late final TextEditingController _backCardCtrl;

  @override
  void initState() {
    super.initState();
    _fontCardCtrl = TextEditingController();
    _backCardCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _fontCardCtrl.dispose();
    _backCardCtrl.dispose();
    super.dispose();
  }

  String title = "";
  void _setTitle(String text) {
    setState(() {
      title = text;
    });
  }

  @override
  Widget build(BuildContext context) {
    final deckState = ref.watch(
      deckControllerProvider((deckId: widget.deckId, wtqClassId: widget.wtqClassId)),
    );
    final deckCardState = ref.watch(deckCardStateProvider(widget.deckId));

    return Scaffold(
      appBar: DeckAppbar(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => StudySelection(title: title)),
          );
        },
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        label: SizedBox(
          width: 200,
          child: Center(
            child: Text("Start (30)", style: TextStyle(fontSize: widget.buttonFontSize)),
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
              _setTitle(deckData.deckName);
              return ListView(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Assets.icons.navButtomIcons.decksOutlineIcon.svg(
                          colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                          width: widget.deckIconSize,
                          height: widget.deckIconSize,
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              deckData.deckName,
                              style: TextStyle(fontSize: widget.deckNameSize),
                            ),
                            Text(
                              deckData.authorName,
                              style: TextStyle(fontSize: widget.authorNameSize),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => ref
                            .read(
                              deckControllerProvider((
                                deckId: widget.deckId,
                                wtqClassId: widget.wtqClassId,
                              )).notifier,
                            )
                            .toggleFavorite(),
                        icon: Icon(deckData.isFavorite ? Icons.star : Icons.star_border),
                      ),
                    ],
                  ),
                  SizedBox(height: widget.sizeBoxHeight),

                  TagCard(deckId: widget.deckId),

                  SizedBox(height: widget.sizeBoxHeight),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      StatusCard(
                        number:
                            deckCardState.value
                                ?.where((element) => element.status == CardStatus.NEW)
                                .length ??
                            0,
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
                        borderColor: Color.fromARGB(197, 255, 247, 135),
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
                  ),
                  SizedBox(height: widget.sizeBoxHeight),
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
                    child: GestureDetector(
                      onTap: () {
                        _backCardCtrl.clear();
                        _fontCardCtrl.clear();
                        showDialog(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              title: const Text("Create card"),
                              content: Column(
                                children: [
                                  TextField(
                                    controller: _fontCardCtrl,
                                    decoration: const InputDecoration(
                                      border: OutlineInputBorder(),
                                      labelText: "font",
                                    ),
                                  ),
                                  TextField(
                                    controller: _backCardCtrl,
                                    decoration: const InputDecoration(
                                      border: OutlineInputBorder(),
                                      labelText: "back",
                                    ),
                                  ),
                                ],
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text("Cancel"),
                                ),
                                TextButton(
                                  onPressed: () {
                                    final font = _fontCardCtrl.text.trim();
                                    final back = _backCardCtrl.text.trim();

                                    ref
                                        .read(deckCardStateProvider(widget.deckId).notifier)
                                        .createCard(font: font, back: back);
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
                        height: 71,
                        child: DashedBorder(
                          dashArray: const [8, 4],
                          child: Center(child: Icon(Icons.add)),
                        ),
                      ),
                    ),
                  ),
                  deckCardState.when(
                    skipLoadingOnReload: true,
                    loading: () => const Center(child: CircularProgressIndicator()),
                    error: (error, stackTrace) => Center(child: Text(error.toString())),
                    data: (data) => Column(
                      children: [
                        ...data.map(
                          (e) => WordCard(
                            font: e.font,
                            back: e.back,
                            cardColor: Colors.white,
                            isFavorite: e.isFavorite,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
