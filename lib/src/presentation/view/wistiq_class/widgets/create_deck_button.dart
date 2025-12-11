import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:wistiq_project/src/core/widgets/dashed_border.dart';
import 'package:wistiq_project/src/presentation/state_controller/wistiq_class/wtq_deck_enrollment_state.dart';

class CreateDeckButton extends HookConsumerWidget {
  const CreateDeckButton({super.key, required this.wtqClassId});

  final int wtqClassId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final newDeckNameCtrl = useTextEditingController();

    return Padding(
      padding: const EdgeInsets.all(8),
      child: GestureDetector(
        onTap: () {
          newDeckNameCtrl.clear();
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: const Text("Create Deck"),
                content: TextField(
                  controller: newDeckNameCtrl,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Deck Name",
                  ),
                ),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
                  TextButton(
                    onPressed: () {
                      final name = newDeckNameCtrl.text.trim();

                      ref
                          .read(deckEnrollmentStateProvider(wtqClassId).notifier)
                          .createDeck(deckName: name);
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
          decoration: const BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(25))),
          width: 336,
          height: 112,
          child: DashedBorder(
            dashArray: const [8, 4],
            child: Center(child: Icon(Icons.add)),
          ),
        ),
      ),
    );
  }
}
