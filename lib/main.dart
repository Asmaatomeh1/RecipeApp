import 'package:flutter/material.dart';
import 'package:food_app/ApiDetail.dart';
import 'package:food_app/FavoriteProvider.dart';
import 'package:food_app/screen/ProfilePage.dart';
import 'package:food_app/screen/favoritesPage.dart';
import 'package:food_app/screen/home.dart';
import 'package:food_app/screen/login.dart';
import 'package:food_app/screen/siginUp.dart';
import 'package:food_app/screen/start.dart';
import 'package:food_app/screen/navig.dart';
import 'package:food_app/widget/routes.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Apidetail.fetchAllMeals();

  final favoriteProvider = FavoriteProvider();
  await favoriteProvider.loadFavorites();

  runApp(
    ChangeNotifierProvider(
      create: (_) => favoriteProvider,
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: Routes.start,
      routes: {
        Routes.start: (context) => Start(),
        Routes.login: (context) => Login(),
        Routes.signup: (context) => Siginup(),
        Routes.home: (context) => Home(),
        Routes.navig: (context) => const Navig(),
        Routes.app: (context) => const FavoritesPage(),
        Routes.profilepage: (context) => const ProfilePage(),
      },
    );
  }
}
