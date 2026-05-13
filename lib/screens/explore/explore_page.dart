import 'package:flutter/material.dart';
import 'package:tourapp/screens/home/screen/build_placelist.dart';
import 'package:tourapp/screens/home/screen/home_page.dart';
import 'package:tourapp/themes/app_colors.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,

            pinned: true,
            floating: false,

            flexibleSpace: FlexibleSpaceBar(
              titlePadding: EdgeInsets.all(2),
              centerTitle: false,
              title: Text(
                "Explore Destinations",
                style: TextStyle(
                  color: AppColors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              background: Container(color: AppColors.secondaryBlue),
            ),
            surfaceTintColor: AppColors.secondaryBlue,
          ),
          SliverPersistentHeader(pinned: true, delegate: SearchBarDelegate()),
          SliverToBoxAdapter(child: PlcasesListView()),
        ],
      ),
    );
  }
}
