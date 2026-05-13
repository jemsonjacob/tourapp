import 'package:flutter/material.dart';
import 'package:tourapp/screens/home/screen/build_placelist.dart';
import 'package:tourapp/themes/app_colors.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              // appbar
              SliverAppBar(
                expandedHeight: 200,
                pinned: true,
                floating: false,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    "Explore Places",
                    style: TextStyle(
                      color: AppColors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  centerTitle: true,
                  background: Container(color: AppColors.secondaryBlue),
                ),
                surfaceTintColor: AppColors.secondaryBlue,
              ),

              // searchbar
              SliverPersistentHeader(
                pinned: true,
                delegate: SearchBarDelegate(),
              ),
              // tabss
              SliverPersistentHeader(pinned: true, delegate: TabBarDelegate()),
            ];
          },

          // tab body
          body: TabBarView(
            children: [
              PlacesListView(),
              PlacesListView(),
              PlacesListView(),
              PlacesListView(),
              PlacesListView(),
            ],
          ),
        ),
      ),
    );
  }

  // @override
  // Widget build(BuildContext context) {
  //   return DefaultTabController(
  //     length: 5,
  //     child: Scaffold(
  //       body: CustomScrollView(
  //         slivers: [
  //           //appbar
  //           SliverappBar(),
  //           // Searchbar
  //           SliverPersistentHeader(pinned: true, delegate: SearchBarDelegate()),
  //           // Tabbar
  //           SliverPersistentHeader(pinned: true, delegate: TabBarDelegate()),
  //           //tabbar view
  //           SliverFillRemaining(
  //             child: TabBarView(
  //               children: [
  //                 PlacesListView(),
  //                 PlacesListView(),
  //                 PlacesListView(),
  //                 PlacesListView(),
  //                 PlacesListView(),
  //               ],
  //             ),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }
}

// searchbar delegate
class SearchBarDelegate extends SliverPersistentHeaderDelegate {
  @override
  double get maxExtent => 70;

  @override
  double get minExtent => 70;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(10),
      alignment: Alignment.center,
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search places...',
          prefixIcon: Icon(Icons.search),
          filled: true,
          fillColor: Colors.grey[300],
          contentPadding: EdgeInsets.symmetric(vertical: 0),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}

// Tabbar delegate
class TabBarDelegate extends SliverPersistentHeaderDelegate {
  @override
  double get maxExtent => 40;

  @override
  double get minExtent => 40;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Colors.white,
      child: TabBar(
        padding: const EdgeInsets.only(left: 20),
        splashBorderRadius: BorderRadius.circular(20),
        tabAlignment: TabAlignment.start,
        isScrollable: true,
        labelColor: Colors.black,
        unselectedLabelColor: Colors.grey,
        dividerColor: Colors.transparent,
        indicatorSize: TabBarIndicatorSize.tab,
        indicatorPadding: EdgeInsets.all(4),
        indicator: ShapeDecoration(
          color: Colors.grey.shade400,
          shape: RoundedRectangleBorder(
            side: BorderSide(),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        tabs: [
          Tab(text: "All"),
          Tab(text: "Historical"),
          Tab(text: "Monument"),
          Tab(text: "Architecture"),
          Tab(text: "Nature"),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}
