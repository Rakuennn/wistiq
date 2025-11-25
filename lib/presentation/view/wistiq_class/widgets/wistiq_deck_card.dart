import 'package:flutter/material.dart';
import 'package:wistiq_project/presentation/view/deck/deck_page.dart';
import 'package:wistiq_project/presentation/state_controller/wistiq_class/model/wtq_deck_enroll_state.dart';

class WistiqDeckCard extends StatelessWidget {
  final WtqDeckEnrollState deckData;
  final int wtqClassId;

  const WistiqDeckCard({super.key, required this.deckData, required this.wtqClassId});

  double getProgress() {
    if (deckData.totalCards == 0) {
      return 0;
    }
    return deckData.progressCards / deckData.totalCards;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Material(
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DeckPage(deckId: deckData.deckId, wtqClassId: wtqClassId),
              ),
            );
          },
          splashFactory: InkRipple.splashFactory,
          borderRadius: BorderRadius.all(Radius.circular(25)),
          child: Ink(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(25)),
              border: Border.fromBorderSide(BorderSide(color: Colors.white)),
            ),
            width: 336,
            height: 112,
            child: Row(
              children: [
                Expanded(child: deckData.profileIcon),
                SizedBox(width: 30),
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: <Widget>[
                      Text(deckData.deckName),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${deckData.progressCards}/${deckData.totalCards}'),
                          LinearProgressIndicator(value: getProgress()),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
