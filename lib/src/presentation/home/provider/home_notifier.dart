import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/domain/usecases/home/get_home.dart';
import 'package:wistiq_project/src/presentation/home/provider/home_state.dart';

class HomeNotifier extends AsyncNotifier<HomeState> {
  @override
  Future<HomeState> build() async {
    final getHomeData = await ref.read(getHomeProvider)();
    return getHomeData.when(
      success: (value) => value,
      failure: (failure) => throw failure,
    );
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
  }
}

final homeNotifierProvider = AsyncNotifierProvider<HomeNotifier, HomeState>(
  () => HomeNotifier(),
);
