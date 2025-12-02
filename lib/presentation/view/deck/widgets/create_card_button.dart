import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/widgets/dashed_border.dart';
import 'package:wistiq_project/presentation/state_controller/deck/deck_card_state.dart';

class CreateCardButton extends ConsumerStatefulWidget {
  const CreateCardButton({super.key, required this.deckId});

  final int deckId;

  @override
  ConsumerState<CreateCardButton> createState() => _CreateCardButtonState();
}

class _CreateCardButtonState extends ConsumerState<CreateCardButton> {
  late final TextEditingController _fontCardCtrl;
  late final TextEditingController _backCardCtrl;

  @override
  void initState() {
    super.initState();
    _fontCardCtrl = TextEditingController();
    _backCardCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _fontCardCtrl.dispose();
    _backCardCtrl.dispose();
    super.dispose();
  }

  void _showCreateDialog() {
    _backCardCtrl.clear();
    _fontCardCtrl.clear();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Create card"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _fontCardCtrl,
                decoration: const InputDecoration(border: OutlineInputBorder(), labelText: "font"),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _backCardCtrl,
                decoration: const InputDecoration(border: OutlineInputBorder(), labelText: "back"),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
            TextButton(
              onPressed: () {
                final font = _fontCardCtrl.text.trim();
                final back = _backCardCtrl.text.trim();

                ref
                    .read(deckCardStateProvider(widget.deckId).notifier)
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

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: GestureDetector(
        onTap: _showCreateDialog,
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
