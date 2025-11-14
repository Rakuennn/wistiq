import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/presentation/view/wistiq_class/view_model/wtq_page_vm.dart';
import 'package:wistiq_project/presentation/view/wistiq_class/model/wtq_page_state.dart';
import 'package:wistiq_project/presentation/view/wistiq_class/view_model/wtq_class_tag_vm.dart';
import 'package:wistiq_project/presentation/view/wistiq_class/view_model/wtq_class_write.dart';

class TagCard extends ConsumerStatefulWidget {
  const TagCard(this.wtqPageTagSelected, this.wtqClassId, {super.key});
  final List<WtqPageTag> wtqPageTagSelected;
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
    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 10),
      child: Wrap(
        spacing: 4,
        runSpacing: 6,
        children: [
          ...widget.wtqPageTagSelected.map(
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
                  Flexible(child: Text(wtq.tagName, maxLines: 1, overflow: TextOverflow.fade, softWrap: false)),
                ],
              ),
            ),
          ),

          GestureDetector(
            onTap: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (context) {
                  final pageStateAsync = ref.watch(wtqPageViewModelProvider(widget.wtqClassId));
                  return pageStateAsync.when(
                    data: (pageState) => _buildBottomSheet(context, pageState),
                    error: (e, s) => const Center(child: Text("Error loading tags")),
                    loading: () => const Center(child: CircularProgressIndicator()),
                  );
                },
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
    );
  }

  Widget _buildTagChip(WtqPageTag tag, bool isSelected) {
    return FilterChip(
      label: Text(tag.tagName),
      onSelected: (val) {
        if (val) {
          ref.read(wtqClassWriteProvider.notifier).addTag(widget.wtqClassId, tag.tagId);
        } else {
          ref.read(wtqClassWriteProvider.notifier).removeTag(widget.wtqClassId, tag.tagId);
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

  Widget _buildBottomSheet(BuildContext context, WtqPageState pageState) {
    return Consumer(
      builder: (context, ref, child) {
        final allTagsAsyncValue = ref.watch(wistiqClassTagsProvider);
        final wtqClassWriteNotifier = ref.read(wtqClassWriteProvider.notifier);

        final selectedTagIds = pageState.tags.map((e) => e.tagId).toSet();

        return FractionallySizedBox(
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
                          wtqClassWriteNotifier.createNewTag(newTagName);
                          _controller.clear();
                        }
                      },
                    ),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                    hintText: 'Enter tag name',
                  ),
                ),
                const SizedBox(height: 24),

                const Text("Selected Tags", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: pageState.tags.map((tag) {
                    return _buildTagChip(tag, true);
                  }).toList(),
                ),
                const SizedBox(height: 24),

                const Text("Available Tags", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),

                Expanded(
                  child: SingleChildScrollView(
                    child: allTagsAsyncValue.when(
                      loading: () => const Center(child: CircularProgressIndicator()),
                      error: (err, stack) => Text('Error loading tags: $err'),
                      data: (availableTags) {
                        final unselectedTags = availableTags.where((tag) => !selectedTagIds.contains(tag.tagId));

                        return Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: unselectedTags.map((tag) {
                            return _buildTagChip(tag, false);
                          }).toList(),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
