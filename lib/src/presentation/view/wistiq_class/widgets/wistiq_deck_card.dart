import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/widgets/slide_animation.dart';
import 'package:wistiq_project/src/presentation/state_controller/wistiq_class/wtq_class_controller.dart';
import 'package:wistiq_project/src/presentation/view/deck/deck_page.dart';
import 'package:wistiq_project/src/presentation/state_controller/wistiq_class/model/wtq_deck_enrollment_state_model.dart';

class WistiqDeckCard extends ConsumerWidget {
  final WtqDeckEnrollmentStateModel deckData;
  final int wtqClassId;

  const WistiqDeckCard({super.key, required this.deckData, required this.wtqClassId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final double progress = deckData.totalCards > 0
        ? deckData.progressCards / deckData.totalCards
        : 0.0;
    final int percentage = (progress * 100).toInt();

    return Padding(
      padding: const EdgeInsets.all(8),
      child: SlidableItem(
        key: ValueKey(deckData.deckId),
        action: DeleteSlideAction(
          borderRadius: BorderRadiusGeometry.all(Radius.circular(25)),
          padding: EdgeInsetsGeometry.all(6),
          onTap: () => ref
              .read(wistiqClassControllerProvider(wtqClassId).notifier)
              .removeDeckFromWistiqClass(deckId: deckData.deckId),
        ),
        maxSlide: 70,
        child: Material(
          color: Colors.transparent,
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
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                borderRadius: BorderRadius.all(Radius.circular(25)),
                border: Border.fromBorderSide(BorderSide(color: Colors.white)),
              ),
              width: 336,
              height: 112,
              child: Row(
                children: [
                  const Expanded(child: Icon(Icons.person, size: 48)),
                  SizedBox(width: 30),
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Text(deckData.deckName),
                        const SizedBox(height: 16),
                        Text('${deckData.progressCards}/${deckData.totalCards} Cards'),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 4,
                            backgroundColor: Colors.grey[700],
                            valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        deckData.isFavorite ? Icon(Icons.star) : Icon(Icons.star_border),
                        Text(
                          "$percentage%",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
