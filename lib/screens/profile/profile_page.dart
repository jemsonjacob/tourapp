import 'package:flutter/material.dart';
import 'package:tourapp/data/profile.dart';
import 'package:tourapp/themes/app_colors.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text("Profile")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: AppColors.primaryBlue,
                  child: Image.asset(
                    'assets/profile.png',
                    height: 40,
                    width: 40,
                  ),
                ),
                Text(
                  profile.name,
                  style: TextStyle(
                    color: AppColors.black,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  profile.email,
                  style: TextStyle(
                    color: AppColors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  spacing: 5,
                  children: [
                    Expanded(
                      child: buildRowContainer(
                        '📍',
                        profile.visits.toString(),
                        'Places\nVisited',
                      ),
                    ),
                    Expanded(
                      child: buildRowContainer(
                        '💓',
                        profile.favs.toString(),
                        'Favorites',
                      ),
                    ),
                    Expanded(
                      child: buildRowContainer(
                        '⭐',
                        profile.ratings.toString(),
                        'Category',
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                Align(
                  alignment: AlignmentGeometry.topStart,
                  child: Text(
                    "Settings",
                    style: TextStyle(
                      color: AppColors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                buildListCard(
                  Icon(Icons.person_2_outlined),
                  'Edit Profile',
                  'Update your personal information',
                ),
                buildListCard(
                  Icon(Icons.notifications_none_outlined),
                  'Notifications',
                  'Manage notifications preferences',
                ),
                buildListCard(
                  Icon(Icons.place_outlined),
                  'Saved Places',
                  'View and manage saved locations',
                ),
                buildListCard(
                  Icon(Icons.download_outlined),
                  'Downloads',
                  'Manage offline maps',
                ),
                buildListCard(
                  Icon(Icons.settings_outlined),
                  'Preferences',
                  'App settings and preferences',
                ),
                SizedBox(height: 30),
                Align(
                  alignment: AlignmentGeometry.topStart,
                  child: Text(
                    "Support",
                    style: TextStyle(
                      color: AppColors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                buildListCard(
                  Icon(Icons.help_outline_sharp),
                  'Help & Support',
                  'Get help with your account',
                ),
                buildListCard(
                  Icon(Icons.info_outline_rounded),
                  'About',
                  'App information and version',
                ),

                SizedBox(height: 10),
                SizedBox(
                  height: 60,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      // ScaffoldMessenger.of(context).showSnackBar(
                      //   SnackBar(content: Text("Shared ${place.name} !")),
                      // );
                    },
                    style: ElevatedButton.styleFrom(
                      side: BorderSide(color: Colors.red),
                    ),
                    child: Text("Logout", style: TextStyle(color: Colors.red)),
                  ),
                ),
                SizedBox(height: 10),
              ],
            ),
          ),
        ),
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

  Widget buildListCard(Icon icons, String title, String? sub) {
    return InkWell(
      onTap: () {},
      child: ListTile(
        leading: icons,
        title: Text(title, style: TextStyle(fontWeight: FontWeight.w500)),
        subtitle: Text(
          sub!,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            overflow: TextOverflow.clip,
          ),
        ),
        trailing: Icon(Icons.arrow_forward_ios),
      ),
    );
  }
}
