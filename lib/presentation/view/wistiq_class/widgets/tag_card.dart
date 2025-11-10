import 'package:flutter/material.dart';

class TagCard extends StatelessWidget {
  TagCard({super.key});

  final List<String> tags = ["tag1", "tag2", "tag3", "tag4", "tag5", "tag6", "tag7", "tag8", "tag9", "tag10"];
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 10),
      child: Wrap(
        spacing: 4,
        runSpacing: 6,
        children: [
          ...tags.map(
            (t) => Container(
              height: 28,
              padding: const EdgeInsets.only(left: 8.0, right: 8.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(8)),
                border: Border.all(color: Colors.white),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [Text(t)]),
            ),
          ),
          GestureDetector(
            onTap: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (BuildContext context) {
                  return FractionallySizedBox(
                    heightFactor: 0.9,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 32, right: 32, top: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 12,
                        children: [
                          Center(
                            child: Container(
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(134, 158, 158, 158),
                                borderRadius: BorderRadius.all(Radius.circular(6)),
                              ),
                              height: 4,
                              width: 60,
                            ),
                          ),
                          Center(child: Text("New Tag")),
                          TextField(
                            controller: _controller,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: const Color.fromARGB(144, 66, 66, 66),
                              suffixIcon: IconButton(icon: Icon(Icons.add), onPressed: () {}),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                              hintText: 'Enter tag name',
                            ),
                          ),
                          Text("Selected Tags"),
                          Flexible(
                            child: SingleChildScrollView(
                              child: Wrap(
                                spacing: 12,
                                runSpacing: 12,
                                children: tags.map((t) {
                                  return FilterChip(
                                    label: Text(t),
                                    onSelected: (val) {},
                                    shape: const StadiumBorder(),
                                    backgroundColor: const Color.fromARGB(144, 66, 66, 66),
                                    labelStyle: const TextStyle(fontSize: 16),
                                    avatar: Icon(Icons.check, size: 20),
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
                          Text("All Tags"),
                          Expanded(
                            child: SingleChildScrollView(
                              child: Wrap(
                                spacing: 12,
                                runSpacing: 12,
                                children: tags.map((t) {
                                  return FilterChip(
                                    label: Text(t),
                                    onSelected: (val) {},
                                    shape: const StadiumBorder(),
                                    backgroundColor: const Color.fromARGB(144, 66, 66, 66),
                                    labelStyle: const TextStyle(fontSize: 16),
                                    avatar: Icon(Icons.add, size: 20),
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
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
    );
  }
}
