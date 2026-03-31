import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/enum/card_status.dart';
import 'package:wistiq_project/src/core/errors/failure.dart';
import 'package:wistiq_project/src/core/errors/result.dart';
import 'package:wistiq_project/src/data/repository/card/card_repository.dart';
import 'package:wistiq_project/src/data/repository/card/card_repository_sqflite.dart';
import 'package:wistiq_project/src/data/repository/user/user_repository.dart';
import 'package:wistiq_project/src/data/repository/user/user_repository_hive.dart';
import 'package:wistiq_project/src/presentation/home/provider/home_state.dart';

class GetHome {
  final UserRepository _userRepository;
  final CardRepository _cardRepository;

  GetHome(this._userRepository, this._cardRepository);

  Future<Result<HomeState, Failure>> call() async {
    return usecaseSafeExecute(() async {
      final getFirstUser = (await _userRepository.getFirstUser()).getOrThrow;
      final getCardToLearnCount =
          (await _cardRepository.getCardStatusCount(CardStatus.ToLearn)).getOrThrow;
      final getCardLearnedCount =
          (await _cardRepository.getCardStatusCount(CardStatus.Learned)).getOrThrow;
      final getCardMasteredCount =
          (await _cardRepository.getCardStatusCount(CardStatus.Mastered)).getOrThrow;

      return HomeState(
        streakDate: getFirstUser?.streak ?? 0,
        toLearnCount: getCardToLearnCount,
        learnedCount: getCardLearnedCount,
        masteredCount: getCardMasteredCount,
      );
    });
  }
}

final getHomeProvider = Provider<GetHome>((ref) {
  final userRepository = ref.read(userRepositoryProvider);
  final cardRepository = ref.read(cardRepositoryProvider);
  return GetHome(userRepository, cardRepository);
});