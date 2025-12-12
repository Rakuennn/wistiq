import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/src/presentation/state_controller/wistiq_class/model/wtq_tag_state_model.dart';
import 'package:wistiq_project/src/presentation/state_controller/wistiq_class/wtq_class_tag_state.dart';

class TagCard extends ConsumerStatefulWidget {
  const TagCard(this.wtqClassId, {super.key});
  final int wtqClassId;

  @override
  ConsumerState<TagCard> createState() => _TagCardState();
}

class _TagCardState extends ConsumerState<TagCard> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final wtqPageTagSelectedAsync = ref.watch(wistiqClassTagsProvider(widget.wtqClassId));

    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 10),
      child: wtqPageTagSelectedAsync.when(
        skipLoadingOnReload: true,
        data: (tagSelectedList) => Wrap(
          spacing: 4,
          runSpacing: 6,
          children: [
            ...tagSelectedList.map(
              (wtq) => Container(
                height: 28,
                padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                  border: Border.all(color: Colors.white),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        wtq.tagName,
                        maxLines: 1,
                        overflow: TextOverflow.fade,
                        softWrap: false,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            GestureDetector(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (context) =>
                      _TagCreationAndSelectionContent(wtqClassId: widget.wtqClassId),
                );
              },
              child: Container(
                height: 28,
                width: 48,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(8)),
                  border: Border.all(color: Colors.white),
                ),
                child: const Center(child: Icon(Icons.add, size: 18)),
              ),
            ),
          ],
        ),
        error: (e, s) => const Center(child: Text("Error loading tags")),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}

class _TagCreationAndSelectionContent extends ConsumerStatefulWidget {
  final int wtqClassId;

  const _TagCreationAndSelectionContent({required this.wtqClassId});

  @override
  ConsumerState<_TagCreationAndSelectionContent> createState() =>
      __TagCreationAndSelectionContentState();
}

class __TagCreationAndSelectionContentState extends ConsumerState<_TagCreationAndSelectionContent> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tagViewModel = ref.read(wistiqClassTagsProvider(widget.wtqClassId).notifier);
    final wtqPageTagSelectedAsync = ref.watch(wistiqClassTagsProvider(widget.wtqClassId));
    final availableTagsAsync = ref.watch(availableTagsProvider(widget.wtqClassId));

    return SafeArea(
      child: FractionallySizedBox(
        heightFactor: 0.9,
        child: Padding(
          padding: const EdgeInsets.only(left: 32, right: 32, top: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Color.fromARGB(134, 158, 158, 158),
                    borderRadius: BorderRadius.all(Radius.circular(6)),
                  ),
                  height: 4,
                  width: 60,
                ),
              ),
              const SizedBox(height: 12),
              const Center(
                child: Text("New Tag", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 16),

              TextField(
                controller: _controller,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color.fromARGB(144, 66, 66, 66),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.add, color: Colors.white),
                    onPressed: () {
                      final newTagName = _controller.text.trim();
                      if (newTagName.isNotEmpty) {
                        ref
                            .read(wistiqClassTagsProvider(widget.wtqClassId).notifier)
                            .createNewTag(newTagName);
                        _controller.clear();
                      }
                    },
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  hintText: 'Enter tag name',
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Selected Tags",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 12),

                      wtqPageTagSelectedAsync.when(
                        skipLoadingOnReload: true,
                        error: (e, s) => const Center(child: Text("Error loading tags")),
                        loading: () => const Center(child: CircularProgressIndicator()),
                        data: (tagSelectedList) {
                          return Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: tagSelectedList.map((tag) {
                              return _buildTagChip(tag, true, tagViewModel);
                            }).toList(),
                          );
                        },
                      ),
                      const SizedBox(height: 24),

                      const Text(
                        "Available Tags",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 12),

                      availableTagsAsync.when(
                        skipLoadingOnReload: true,
                        loading: () => const Center(child: CircularProgressIndicator()),
                        error: (err, stack) => Text('Error loading tags: $err'),
                        data: (availableTags) {
                          return Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: availableTags.map((tag) {
                              return _buildTagChip(tag, false, tagViewModel);
                            }).toList(),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTagChip(
    WtqPageTagStateModel tag,
    bool isSelected,
    WistiqClassTagState tagViewModel,
  ) {
    return FilterChip(
      label: Text(tag.tagName),
      onSelected: (val) {
        if (val) {
          tagViewModel.addTagToWtqClass(tag.tagId);
        } else {
          tagViewModel.removeWtqClassTag(tag.tagId);
        }
      },
      selected: isSelected,
      shape: const StadiumBorder(),
      backgroundColor: isSelected
          ? Theme.of(context).primaryColor.withValues(alpha: 0.8)
          : const Color.fromARGB(144, 66, 66, 66),
      labelStyle: const TextStyle(fontSize: 16, color: Colors.white),
      avatar: Icon(isSelected ? Icons.check : Icons.add, size: 20, color: Colors.white),
    );
  }
}
