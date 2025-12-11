import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/src/core/widgets/dashed_border.dart';
import 'package:wistiq_project/src/presentation/state_controller/deck/deck_card_state.dart';

class CreateCardButton extends HookConsumerWidget {
  const CreateCardButton({super.key, required this.deckId});

  final int deckId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fontCardCtrl = useTextEditingController();
    final backCardCtrl = useTextEditingController();

    void showCreateDialog() {
      fontCardCtrl.clear();
      backCardCtrl.clear();
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text("Create card"),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: fontCardCtrl,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "font",
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: backCardCtrl,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "back",
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
              TextButton(
                onPressed: () {
                  final font = fontCardCtrl.text.trim();
                  final back = backCardCtrl.text.trim();

                  ref
                      .read(deckCardStateProvider(deckId).notifier)
                      .createCard(font: font, back: back);
                  Navigator.pop(context);
                },
                child: const Text("Create"),
              ),
            ],
          );
        },
      );
    }

    return Padding(
      padding: const EdgeInsets.all(8),
      child: GestureDetector(
        onTap: showCreateDialog,
        child: Container(
          decoration: const BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(25))),
          width: 336,
          height: 71,
          child: DashedBorder(
            dashArray: const [8, 4],
            child: const Center(child: Icon(Icons.add)),
          ),
        ),
      ),
    );
  }
}
