import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class CardSelectionController {
  final Set<int> selectedIds;
  final void Function(int) toggle;
  final VoidCallback clear;
  final void Function(List<int>) selectAll;

  CardSelectionController({
    required this.selectedIds,
    required this.toggle,
    required this.clear,
    required this.selectAll,
  });

  bool isSelected(int id) => selectedIds.contains(id);
}

CardSelectionController useCardSelection() {
  final state = useState<Set<int>>({});

  final toggle = useCallback((int cardId) {
    final newSet = Set<int>.from(state.value);
    if (newSet.contains(cardId)) {
      newSet.remove(cardId);
    } else {
      newSet.add(cardId);
    }
    state.value = newSet;
  }, [state]);
  final clear = useCallback(() {
    state.value = {};
  }, []);

  final selectAll = useCallback((List<int> allIds) {
    state.value = Set.from(allIds);
  }, []);

  return CardSelectionController(
    selectedIds: state.value,
    toggle: toggle,
    clear: clear,
    selectAll: selectAll,
  );
}
