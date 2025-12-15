import 'package:wistiq_project/src/core/models/enum/flash_card_rating.dart';
import 'package:wistiq_project/src/presentation/state_controller/flash_card/model/flash_card_model.dart';

class FlashCardSessionStateModel {
  final List<FlashCardModel> cards;
  final int currentIndex;
  final bool isFlipped;
  final bool isFinished;
  final Map<int, FlashCardRating> results;

  FlashCardSessionStateModel({
    required this.cards,
    this.currentIndex = 0,
    this.isFlipped = false,
    this.isFinished = false,
    this.results = const {},
  });

  FlashCardModel? get currentCard =>
      (currentIndex >= 0 && currentIndex < cards.length) ? cards[currentIndex] : null;

  FlashCardSessionStateModel copyWith({
    List<FlashCardModel>? cards,
    int? currentIndex,
    bool? isFlipped,
    bool? isFinished,
    Map<int, FlashCardRating>? results,
  }) {
    return FlashCardSessionStateModel(
      cards: cards ?? this.cards,
      currentIndex: currentIndex ?? this.currentIndex,
      isFlipped: isFlipped ?? this.isFlipped,
      isFinished: isFinished ?? this.isFinished,
      results: results ?? this.results,
    );
  }
}