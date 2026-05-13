import 'package:flutter/material.dart';
import 'package:tourapp/themes/app_colors.dart';

class SliverappBar extends StatelessWidget {
  const SliverappBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 200,
      pinned: true,
      floating: false,
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          "Explore Places",
          style: TextStyle(color: AppColors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        background: Container(color: AppColors.secondaryBlue),
      ),
      surfaceTintColor: AppColors.secondaryBlue,
    );
  }
}
