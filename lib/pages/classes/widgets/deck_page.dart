import 'package:flutter/material.dart';
import 'package:wistiq_project/pages/classes/widgets/dashed_border.dart';
import 'package:wistiq_project/pages/home/widgets/wistiq_card.dart';

class DeckPage extends StatelessWidget {
  const DeckPage({super.key});

  final double sizeBoxHeight = 20.0;
  final double classNameSize = 18.0;
  final double authorNameSize = 16.0;
  final double classIconSize = 80;
  final double buttonFontSize = 18;
  @override
  Widget build(BuildContext context) {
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
          child: Center(child: Text("Start (30)" , style:TextStyle(fontSize: buttonFontSize),)),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Row(
              children: [
                Expanded(
                  child: Icon(Icons.layers_outlined, color: Colors.white,size: classIconSize,),
                ),
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text("Class Name",style: TextStyle(fontSize: classNameSize),), Text("Author Name",style: TextStyle(fontSize: authorNameSize))],
                  ),
                ),
                Icon(Icons.star),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 10),
              child: Row(children: [TagCard(), TagCard(), TagCard()]),
            ),
            SizedBox(height: sizeBoxHeight),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                StatusCard(
                  number: 100,
                  status: "New",
                  borderColor: Colors.white,
                ),
                StatusCard(
                  number: 75,
                  status: "Learning",
                  borderColor: Color.fromARGB(197, 255, 247, 135),
                ),
                StatusCard(
                  number: 25,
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
            WistiqCard(title: "title", onTap: () {}),
            WistiqCard(title: "title", onTap: () {}),
            WistiqCard(title: "title", onTap: () {}),
            WistiqCard(title: "title", onTap: () {}),
          ],
        ),
      ),
    );
  }
}

class StatusCard extends StatelessWidget {
  final int number;
  final String status;
  final Color borderColor;
  const StatusCard({
    super.key,
    required this.number,
    required this.status,
    required this.borderColor,
  });

  final double fontSizeNumber = 24;
  final double fontSizeStatus = 18;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 92,
      width: 106,
      decoration: BoxDecoration(
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.all(Radius.circular(24)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [Text("$number",style: TextStyle(fontSize: fontSizeNumber),), Text(status,style: TextStyle(fontSize: fontSizeStatus))],
      ),
    );
  }
}

class TagCard extends StatelessWidget {
  const TagCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          border: Border.all(color: Colors.white),
        ),
        child: Padding(padding: const EdgeInsets.all(4), child: Text("Tag1")),
      ),
    );
  }
}
