import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:food_app/FavoriteProvider.dart';
import 'package:food_app/database_helper.dart';
import 'package:food_app/screen/ProfilePage.dart';
import 'package:food_app/screen/favoritesPage.dart';
import 'package:food_app/screen/home.dart';
//import 'package:food_app/screen/profilePage.dart' hide ProfilePage;

import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:food_app/screen/home.dart';
import 'package:food_app/screen/favoritesPage.dart';
import 'package:food_app/screen/settings.dart';
import 'package:food_app/style.dart';

class Navig extends StatefulWidget {
  const Navig({super.key});

  @override
  State<Navig> createState() => _NavigState();
}

class _NavigState extends State<Navig> {
  Widget wid = Home();
  int ind = 0;

  @override
  void initState() {
    super.initState();
    fun();
  }

  fun() async {
    final favoriteProvider = FavoriteProvider();
    await favoriteProvider.loadFavorites();
    final db = DatabaseHelper();
    final currentUser = await db.getCurrentUser();
    if (currentUser != null) {
      print(currentUser['name']);
      print(currentUser['email']);
    } else {
      print('asdasdasd');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: wid,
      bottomNavigationBar: CurvedNavigationBar(
        index: ind,
        onTap: (value) {
          setState(() {
            ind = value;
            switch (value) {
              case 0:
                wid = Home();
                break;
              case 1:
                wid = FavoritesPage();
                break;
              case 2:
                wid = ProfilePage();
                break;
              case 3:
                wid = Settings();
                break;
            }
          });
        },
        items: [
          Icon(Icons.home, color: Style.titlecol),
          Icon(Icons.favorite, color: Style.titlecol),
          Icon(Icons.person, color: Style.titlecol),
          Icon(Icons.settings, color: Style.titlecol),
        ],
        buttonBackgroundColor: Style.catacol,
        color: Style.navicol,
        backgroundColor: Colors.transparent,
      ),
    );
  }
}
