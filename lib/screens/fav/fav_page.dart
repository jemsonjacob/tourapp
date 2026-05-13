import 'package:flutter/material.dart';
import 'package:tourapp/screens/home/screen/build_placelist.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text("Favorite Places")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(children: [PlcasesListView()]),
      ),
    );
  }
}
