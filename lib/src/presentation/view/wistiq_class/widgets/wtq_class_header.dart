import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/presentation/state_controller/wistiq_class/model/wtq_page_state_model.dart';
import 'package:wistiq_project/src/presentation/state_controller/wistiq_class/wtq_page_state.dart';

class WtqClassHeader extends ConsumerWidget {
  const WtqClassHeader({super.key, required this.classData, required this.wtqClassId});

  final WtqPageStateModel classData;
  final int wtqClassId;

  final double classNameSize = 18.0;
  final double authorNameSize = 16.0;
  final double classIconSize = 80;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      children: [
        Expanded(
          child: Icon(Icons.layers_outlined, color: Colors.white, size: classIconSize),
        ),
        Expanded(
          flex: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(classData.className, style: TextStyle(fontSize: classNameSize)),
              Text(classData.authorName, style: TextStyle(fontSize: authorNameSize)),
            ],
          ),
        ),
        IconButton(
          onPressed: () => ref.read(wtqPageStateProvider(wtqClassId).notifier).toggleFavorite(),
          icon: Icon(classData.isFavorite ? Icons.star : Icons.star_border),
        ),
      ],
    );
  }
}
