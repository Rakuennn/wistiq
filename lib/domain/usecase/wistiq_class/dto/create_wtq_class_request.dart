class CreateWtqClassRequest {
  final String className;
  final List<int> tags;
  final bool visibility;
  final int ownerId;

  CreateWtqClassRequest({
    required this.className,
    required this.tags,
    this.visibility = false,
    required this.ownerId,
  });
}
