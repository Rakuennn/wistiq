import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/src/presentation/state/wistiq_class/wtq_deck_enrollment_state.dart';
import 'package:wistiq_project/src/presentation/state/wistiq_class/wtq_page_state.dart';
import 'package:wistiq_project/src/presentation/view/wistiq_class/widgets/_wtq_class_widgets.dart';

@RoutePage()
class WistiqClassPage extends ConsumerWidget {
  const WistiqClassPage({super.key, @PathParam('id') required this.wtqClassId});

  final int wtqClassId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wtqPageState = ref.watch(wtqPageStateProvider(wtqClassId));
    final wtqDeckEnrollViewModel = ref.watch(deckEnrollmentStateProvider(wtqClassId));

    return Scaffold(
      appBar: const WtqClassAppbar(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        label: SizedBox(
          width: 200,
          child: Center(child: Text("Start (30)", style: TextStyle(fontSize: 18))),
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
                WtqClassHeader(classData: data, wtqClassId: wtqClassId),
                TagCard(data.wtqClassId),
                const SizedBox(height: 20),
                WtqClassStats(wtqClassId: wtqClassId),
                const SizedBox(height: 20),
                WtqClassFilterBar(wtqClassId: wtqClassId),
                CreateDeckButton(wtqClassId: wtqClassId),
                wtqDeckEnrollViewModel.when(
                  skipLoadingOnReload: true,
                  error: (e, s) =>
                      Scaffold(body: Center(child: Text('fail to fetch Wistiq Deck: $e'))),
                  loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
                  data: (data) => Column(
                    children: [
                      ...data.map((e) => WistiqDeckCard(deckData: e, wtqClassId: wtqClassId)),
                    ],
                  ),
                ),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
