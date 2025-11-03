class CreateWtqClassRequest {
  final String className;
  final int tags;
  final bool visibility;

  CreateWtqClassRequest({
    required this.className,
    required this.tags,
    this.visibility = false,
  });
}
