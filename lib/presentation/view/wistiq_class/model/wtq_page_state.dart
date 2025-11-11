class WtqPageState {
  final int wtqClassId;
  final String className;
  final String authorName;
  final List<WtqPageTag> tags;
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

class WtqPageTag {
  final int tagId;
  final String tagName;

  WtqPageTag(this.tagId, this.tagName);
}
