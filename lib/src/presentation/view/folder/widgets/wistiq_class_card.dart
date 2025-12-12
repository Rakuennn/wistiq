import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/core/widgets/slide_animation.dart';
import 'package:wistiq_project/src/presentation/state_controller/folder/folder_controller.dart';

class WistiqClassCard extends ConsumerWidget {
  final String className;
  final int cardCount;
  final bool isFavorite;
  final int classId;

  final void Function() onTap;

  const WistiqClassCard({
    super.key,
    required this.onTap,
    required this.className,
    this.cardCount = 0,
    this.isFavorite = false,
    required this.classId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: SlidableItem(
        key: ValueKey(classId),
        maxSlide: 65,
        action: DeleteSlideAction(
          borderRadius: BorderRadiusGeometry.all(Radius.circular(25)),
          padding: EdgeInsetsGeometry.all(6),
          onTap: () => ref.read(folderControllerProvider.notifier).deleteWTQClass(classId),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            splashFactory: InkRipple.splashFactory,
            borderRadius: BorderRadius.all(Radius.circular(25)),
            child: Ink(
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                borderRadius: BorderRadius.all(Radius.circular(25)),
                border: Border.fromBorderSide(BorderSide(color: Colors.white)),
              ),
              height: 112,
              child: Row(
                children: [
                  Expanded(child: Icon(Icons.book, color: Colors.white)),
                  SizedBox(width: 30),
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: <Widget>[
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(className, style: TextStyle(fontSize: 18)),
                            Text('$cardCount  Cards', style: TextStyle(fontSize: 16)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(height: 10),
                        isFavorite ? Icon(Icons.star) : Icon(Icons.star_border),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
