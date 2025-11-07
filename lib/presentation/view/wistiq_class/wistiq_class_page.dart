import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/presentation/view_model/wistiq_class_vm.dart';
import 'package:wistiq_project/presentation/widgets/dashed_border.dart';
import 'package:wistiq_project/presentation/view/deck/deck_page.dart';
import 'package:wistiq_project/presentation/view/wistiq_class/class_state.dart';
import 'package:wistiq_project/presentation/view/wistiq_class/widgets/status_card.dart';
import 'package:wistiq_project/presentation/view/wistiq_class/widgets/tag_card.dart';
import 'package:wistiq_project/presentation/view/home/widgets/wistiq_card.dart';

class WistiqClassPage extends ConsumerWidget {
  const WistiqClassPage({super.key, required this.wtqClassId});

  final int wtqClassId;
  final double sizeBoxHeight = 20.0;
  final double classNameSize = 18.0;
  final double authorNameSize = 16.0;
  final double classIconSize = 80;
  final double buttonFontSize = 18;
  final double tagGap = 4;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final toggleStarIcon = ref.watch(starIconProvider);
    final wistiqClass = ref.watch(wistiqClassVMProvider.notifier).loadWistiqClass(wtqClassId);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Row(
          children: [
            Spacer(),
            IconButton(
              icon: const Icon(Icons.calendar_month),
              onPressed: () {},
            ),
            IconButton(icon: const Icon(Icons.search), onPressed: () {}),
            IconButton(icon: const Icon(Icons.more_horiz), onPressed: () {}),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        label: SizedBox(
          width: 200,
          child: Center(
            child: Text(
              "Start (30)",
              style: TextStyle(fontSize: buttonFontSize),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 16, right: 16),
          child: ListView(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Icon(
                      Icons.layers_outlined,
                      color: Colors.white,
                      size: classIconSize,
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          wistiqClass?.className ?? 'error',
                          style: TextStyle(fontSize: classNameSize),
                        ),
                        Text(
                          "Author Name", //TODO: load actual author name
                          style: TextStyle(fontSize: authorNameSize),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => ref.read(starIconProvider.notifier).state =
                        !toggleStarIcon,
                    icon: Icon(toggleStarIcon ? Icons.star : Icons.star_border),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10, right: 10),
                child: Row(
                  children: [
                    //ToDO: load actual tags
                    TagCard(text: "tag1"),
                    SizedBox(width: tagGap),
                    TagCard(text: "tag1"),
                    SizedBox(width: tagGap),
                    TagCard(text: "tag1"),
                    SizedBox(width: tagGap),
                    GestureDetector(
                      child: Container(
                        height: 28,
                        width: 48,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                          border: Border.all(color: Colors.white),
                        ),
                        child: Center(child: Icon(Icons.add)),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: sizeBoxHeight),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  StatusCard(
                    number: 100, //TODO: load actual number
                    status: "New",
                    borderColor: Colors.white,
                  ),
                  StatusCard(
                    number: 75,//TODO: load actual number
                    status: "Learning",
                    borderColor: Color.fromARGB(197, 255, 247, 135),
                  ),
                  StatusCard(
                    number: 25, //TODO: load actual number
                    status: "Review",
                    borderColor: const Color.fromARGB(255, 132, 255, 138),
                  ),
                ],
              ),
              SizedBox(height: sizeBoxHeight),
              Container(
                width: 319,
                height: 36.99,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(24)),
                  color: const Color.fromARGB(83, 206, 206, 206),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [Text("All (12) "), Text("Favorite (1)")],
                ),
              ),
              SizedBox(
                width: 320,
                height: 37,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(icon: Icon(Icons.sort), onPressed: () {}),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Container(
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(25)),
                  ),
                  width: 336,
                  height: 112,
                  child: DashedBorder(
                    dashArray: const [8, 4],
                    child: Center(child: Icon(Icons.add)),
                  ),
                ),
              ),
              WistiqCard(
                title: "title",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const DeckPage()),
                  );
                },
              ),
              WistiqCard(title: "title", onTap: () {}),
              WistiqCard(title: "title", onTap: () {}),
              WistiqCard(title: "title", onTap: () {}),
              SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}