// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:tourapp/model/place_model.dart';
import 'package:tourapp/themes/app_colors.dart';

class PlaceDetailPage extends StatelessWidget {
  const PlaceDetailPage({super.key, required this.place});

  final PlaceModel place;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          // appbar
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            floating: false,
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: AlignmentGeometry.topRight,
                    end: AlignmentGeometry.bottomEnd,
                    colors: [Colors.blueGrey.shade200, Colors.white],
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Image.asset(place.img),
                ),
              ),
            ),
            surfaceTintColor: AppColors.secondaryBlue,
          ),

          //body
          SliverToBoxAdapter(child: placeDetails(context, place: place)),
        ],
      ),
    );
  }

  Widget placeDetails(BuildContext context, {required PlaceModel place}) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            place.name,
            style: TextStyle(
              color: AppColors.black,
              fontWeight: FontWeight.bold,
              fontSize: 30,
            ),
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Icon(Icons.location_on, color: AppColors.black, size: 15),
              Text(
                place.loc,
                style: TextStyle(
                  color: AppColors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            spacing: 5,
            children: [
              Container(
                height: 40,
                width: 80,
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.star, color: AppColors.backgroundColor),
                    Text(
                      " ${place.rating}",
                      style: TextStyle(
                        color: AppColors.backgroundColor,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                "${place.review} reviews",
                style: TextStyle(
                  color: AppColors.black,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Row(
            spacing: 5,
            children: [
              Expanded(
                child: buildRowContainer(
                  '💰',
                  "\$ ${place.price.toString()}",
                  'Entry Fee',
                ),
              ),
              Expanded(
                child: buildRowContainer(
                  '📏',
                  "${place.distance.toString()} km",
                  'Distance',
                ),
              ),
              Expanded(
                child: buildRowContainer(
                  '🔗',
                  place.category.toString(),
                  'Category',
                ),
              ),
            ],
          ),
          SizedBox(height: 30),
          Text(
            "About",
            style: TextStyle(
              color: AppColors.black,
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 10),
          Text(
            place.about,
            style: TextStyle(
              color: AppColors.black,
              fontSize: 16,
              fontWeight: FontWeight.normal,
            ),
          ),
          SizedBox(height: 30),
          Text(
            "Activites",
            style: TextStyle(
              color: AppColors.black,
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),

          Wrap(
            spacing: 20,
            runSpacing: 10,
            children: place.activities.map((item) {
              return Chip(
                label: Text("✔️ $item"),
                backgroundColor: Colors.white,
              );
            }).toList(),
          ),
          SizedBox(height: 30),
          SizedBox(
            height: 60,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Booking of ${place.name} initiated !"),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.secondaryBlue,
                side: BorderSide(color: Colors.grey),
              ),
              child: Text(
                "Book Now",
                style: TextStyle(color: AppColors.backgroundColor),
              ),
            ),
          ),
          SizedBox(height: 10),
          SizedBox(
            height: 60,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Shared ${place.name} !")),
                );
              },
              style: ElevatedButton.styleFrom(
                side: BorderSide(color: Colors.grey),
              ),
              child: Text("Share", style: TextStyle(color: Colors.blueGrey)),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildRowContainer(String img, String titile, String subtitle) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.secondaryBlue.withAlpha(85),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        spacing: 5,
        children: [
          Text(img, style: TextStyle(fontSize: 18)),
          Text(
            titile,
            style: TextStyle(
              color: AppColors.black,
              fontSize: 14,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            subtitle,
            style: TextStyle(
              color: AppColors.black,
              fontSize: 14,
              fontWeight: FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
