import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/domain/dto/create_wtq_class_request.dart';
import 'package:wistiq_project/domain/models/class_enrollment_model.dart';
import 'package:wistiq_project/presentation/view/search/search_page.dart';
import 'package:wistiq_project/presentation/view_model/class_enrollment_vm.dart';
import 'package:wistiq_project/presentation/view_model/user_vm.dart';
import 'package:wistiq_project/presentation/view_model/wistiq_class_vm.dart';


class FolderAppbar extends ConsumerStatefulWidget
    implements PreferredSizeWidget {
  const FolderAppbar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  ConsumerState<FolderAppbar> createState() => _FolderAppbarState();
}

class _FolderAppbarState extends ConsumerState<FolderAppbar> {
  late final TextEditingController _newClassNameCtrl;

  @override
  void initState() {
    super.initState();
    _newClassNameCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _newClassNameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final userAsync = ref.watch(userVMProvider);

    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      title: Row(
        children: [
          const Text("Class"),
          const Spacer(),
          IconButton(icon: const Icon(Icons.calendar_month), onPressed: () {}),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SearchPage()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              _newClassNameCtrl.clear();
              showDialog(
                context: context,
                builder: (BuildContext context) => AlertDialog(
                  title: const Text('New Class'),
                  content: TextField(
                    controller: _newClassNameCtrl,
                    decoration: const InputDecoration(
                      hintText: "Enter class name",
                    ),
                  ),
                  actions: <Widget>[
                    TextButton(
                      onPressed: () => Navigator.pop(context, 'Cancel'),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () async {
                        final name = _newClassNameCtrl.text.trim();
                        CreateWtqClassRequest request = CreateWtqClassRequest(
                          className: name,
                          ownerId: userAsync.value!.id,
                          visibility: false,
                          tags: List.empty()
                        );

                        debugPrint('Creating class with name: $name');

                        int newClassId = await ref
                            .read(wistiqClassVMProvider.notifier)
                            .saveWistiqClass(request);

                        ClassEnrollmentModel enrollment = ClassEnrollmentModel(
                          id: '${userAsync.value!.id}:$newClassId',
                          userId: userAsync.value!.id,
                          classId: newClassId,
                          lastReviewedAt: DateTime.now(),
                          isFavorite: false,
                        );
                        
                        if (newClassId != -1) {
                          ref
                              .read(classEnrollmentVMProvider.notifier)
                              .addOrUpdateEnrollment(enrollment);
                        }
                        if (context.mounted) {
                          Navigator.of(context).pop();
                        }
                      },
                      child: const Text('Save'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
