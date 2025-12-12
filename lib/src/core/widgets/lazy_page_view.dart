import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:wistiq_project/src/core/utils/wrapper_keep_alive.dart';

class LazyPageView extends HookWidget {
  const LazyPageView({
    super.key,
    required this.index,
    required this.children,
    this.alignment = AlignmentDirectional.topStart,
    this.sizing = StackFit.loose,
    this.controller,
    this.onPageChanged,
  });

  final int index;
  final PageController? controller;
  final Function(int)? onPageChanged;
  final List<Widget> children;
  final AlignmentGeometry alignment;
  final StackFit sizing;

  @override
  Widget build(BuildContext context) {
    final loadedIndexes = useState<Set<int>>({index});

    useEffect(() {
      if (!loadedIndexes.value.contains(index)) {
        loadedIndexes.value = {...loadedIndexes.value, index};
      }
      return null;
    }, [index]);

    return PageView(
      controller: controller,
      onPageChanged: onPageChanged,
      children: [
        for (int i = 0; i < children.length; i++)
          loadedIndexes.value.contains(i)
              ? WrapperKeepAlive(wantKeepAlive: true, child: children[i])
              : const SizedBox.shrink(),
      ],
    );
  }
}
