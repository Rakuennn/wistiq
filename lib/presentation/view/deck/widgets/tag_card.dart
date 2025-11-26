import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/presentation/state_controller/deck/deck_tags.dart';
import 'package:wistiq_project/presentation/state_controller/deck/model/deck_tags_model.dart';
import 'package:wistiq_project/presentation/state_controller/tag/tag_controller.dart';

class TagCard extends ConsumerStatefulWidget {
  const TagCard({super.key,required this.deckId});
  final int deckId;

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
    final deckTagsAsync = ref.watch(deckTagsProvider(widget.deckId));

    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 10),
      child: deckTagsAsync.when(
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
                      _TagCreationAndSelectionContent(deckId: widget.deckId),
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
  final int deckId;

  const _TagCreationAndSelectionContent({required this.deckId});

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
    final availableTagsAsync = ref.watch(availableDeckTagsProvider(widget.deckId));
    final selectedTagsAsync = ref.watch(deckTagsProvider(widget.deckId));
    final deckTagsNotifier = ref.read(deckTagsProvider(widget.deckId).notifier);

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
                            .read(tagControllerProvider.notifier)
                            .createTag(name:newTagName);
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

                      selectedTagsAsync.when(
                        skipLoadingOnReload: true,
                        error: (e, s) => const Center(child: Text("Error loading tags")),
                        loading: () => const Center(child: CircularProgressIndicator()),
                        data: (tagSelectedList) {
                          return Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: tagSelectedList.map((tag) {
                              return _buildTagChip(tag, true, deckTagsNotifier);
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
                              return _buildTagChip(tag, false, deckTagsNotifier);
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

  Widget _buildTagChip(DeckTagsModel tag, bool isSelected, DeckTags deckTagsNotifier) {
    return FilterChip(
      label: Text(tag.tagName),
      onSelected: (val) {
        if (val) {
          deckTagsNotifier.addTag(tag.tagId);
        } else {
          deckTagsNotifier.removeTag(tag.tagId);
        }
      },
      selected: isSelected,
      shape: const StadiumBorder(),
      backgroundColor: isSelected
          ? Theme.of(context).primaryColor.withOpacity(0.8)
          : const Color.fromARGB(144, 66, 66, 66),
      labelStyle: const TextStyle(fontSize: 16, color: Colors.white),
      avatar: Icon(isSelected ? Icons.check : Icons.add, size: 20, color: Colors.white),
    );
  }
}