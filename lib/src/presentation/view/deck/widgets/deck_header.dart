import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/resources/gen/assets.gen.dart';
import 'package:wistiq_project/src/presentation/state/deck/deck_page_state.dart';
import 'package:wistiq_project/src/presentation/state/deck/model/deck_page_state_model.dart';

class DeckHeader extends ConsumerWidget {
  const DeckHeader({
    super.key,
    required this.deckData,
    required this.deckId,
    required this.wtqClassId,
  });

  final DeckPageStateModel deckData;
  final int deckId;
  final int? wtqClassId;

  final double deckNameSize = 18.0;
  final double authorNameSize = 16.0;
  final double deckIconSize = 80;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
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
        // TODO: add case deckenrollment to user
        if (wtqClassId != null)
          IconButton(
            onPressed: () => ref
                .read(deckPageStateProvider((deckId: deckId, wtqClassId: wtqClassId)).notifier)
                .toggleDeckEnrollmentFavorite(),
            icon: Icon(deckData.isFavorite ? Icons.star : Icons.star_border),
          ),
      ],
    );
  }
}
