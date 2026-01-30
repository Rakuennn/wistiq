import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repository/card/card_repository.dart';
import 'package:wistiq_project/src/data/repository/card/card_repository_sqflite.dart';

class ToggleFavoriteCard {
  final CardRepository cardRepository;

  ToggleFavoriteCard(this.cardRepository);
  Future<Result<void, Failure>> call(String cardId) {
    return cardRepository.toggleFavorite(cardId);
  }
}

final toggleFavoriteCardProvider = Provider<ToggleFavoriteCard>((ref) {
  final cardRepository = ref.read(cardRepositoryProvider);
  return ToggleFavoriteCard(cardRepository);
});