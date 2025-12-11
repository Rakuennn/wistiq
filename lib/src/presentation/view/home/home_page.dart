import 'package:flutter/material.dart';
import 'package:wistiq_project/src/presentation/view/home/widgets/more_card.dart';
import 'package:wistiq_project/src/presentation/view/home/widgets/section_title.dart';
import 'package:wistiq_project/src/presentation/view/home/widgets/wistiq_card.dart';
import 'package:wistiq_project/src/presentation/view/search/search_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Row(
          children: [
            const Icon(Icons.local_fire_department_outlined),
            const SizedBox(width: 8),
            Text('12', style: TextStyle(color: Colors.white)),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.grid_view_outlined),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.calendar_month_outlined),
              onPressed: () {},
            ),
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
              icon: const Icon(Icons.notifications_none_outlined),
              onPressed: () {},
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SectionTitle(title: "Daily Card"),
            SliverPadding(
              padding: EdgeInsets.all(10),
              sliver: SliverList.list(
                children: [
                  WistiqCard(
                    title: "Review Card",
                    onTap: () {
                      // Navigator.of(context).push(
                      //   MaterialPageRoute<void>(
                      //     builder: (context) => const SecondScreen(),
                      //   ),
                      // );
                    },
                  ),
                ],
              ),
            ),
            SectionTitle(title: "Learn & New Card"),
            SliverPadding(
              padding: EdgeInsets.all(10),
              sliver: SliverList.list(
                children: [
                  WistiqCard(
                    title: "Leaning Card",
                    onTap: () {
                      // Navigator.of(context).push(
                      //   MaterialPageRoute<void>(
                      //     builder: (context) => const SecondScreen(),
                      //   ),
                      // );
                    },
                  ),
                  WistiqCard(
                    title: "New Card",
                    onTap: () {
                      // Navigator.of(context).push(
                      //   MaterialPageRoute<void>(
                      //     builder: (context) => const SecondScreen(),
                      //   ),
                      // );
                    },
                  ),
                ],
              ),
            ),
            SectionTitle(title: "Recently Class"),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 200,
                child: GridView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  physics: const BouncingScrollPhysics(),
                  primary: false,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    mainAxisExtent: 220,
                  ),
                  itemCount: 6,
                  itemBuilder: (context, i) {
                    return Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(35)),
                        border: Border.fromBorderSide(
                          BorderSide(color: Colors.white),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [Text("Class Name"), Text("3 Decks")],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            SectionTitle(title: "More"),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              sliver: SliverGrid.builder(
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 260,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 3 / 4,
                ),
                itemCount: 1,
                itemBuilder: (context, i) =>
                    const MoreCard(title: 'Random Deck', icon: Icons.style),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
