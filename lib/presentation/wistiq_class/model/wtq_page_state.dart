import 'package:wistiq_project/presentation/wistiq_class/model/wtq_tag_state.dart';

class WtqPageState {
  final int wtqClassId;
  final String className;
  final String authorName;
  final List<WtqPageTagState> tags;
  final bool isFavorite;
  final bool visibility;

  WtqPageState({
    required this.wtqClassId,
    required this.className,
    required this.authorName,
    required this.tags,
    required this.isFavorite,
    required this.visibility,
  });
}