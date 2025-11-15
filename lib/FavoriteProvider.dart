import 'package:flutter/foundation.dart';
import 'package:food_app/ApiDetail.dart';
import 'package:food_app/Meal.dart';
import 'package:food_app/database_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoriteProvider extends ChangeNotifier {
  //String email = '';

  static Set<String> _favoriteMealIds = {};

  static Set<String> get favoriteMealIds => _favoriteMealIds;

  Future<void> loadFavorites() async {
    String email;
    _favoriteMealIds = {};
    final db = DatabaseHelper();
    final currentUser = await db.getCurrentUser();

    if (currentUser != null && currentUser['email'] != null) {
      email = currentUser['email']!;
    } else {
      email = 'guest';
    }

    final prefs = await SharedPreferences.getInstance();
    final favs = prefs.getStringList('favoriteMeals_$email') ?? [];
    _favoriteMealIds = favs.toSet();
    notifyListeners();
  }

  void toggleFavorite(String mealId) async {
    final db = DatabaseHelper();
    final currentUser = await db.getCurrentUser();
    final email = currentUser!['email'];
    print('$email $mealId ${currentUser!['email']}');
    if (_favoriteMealIds.contains(mealId)) {
      _favoriteMealIds.remove(mealId);
    } else {
      _favoriteMealIds.add(mealId);
    }
    await saveFavorites();
    notifyListeners();
  }

  Future<void> saveFavorites() async {
    // String email;
    final db = DatabaseHelper();
    final currentUser = await db.getCurrentUser();
    final email = currentUser!['email'];
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      'favoriteMeals_$email',
      _favoriteMealIds.toList(),
    );
  }

  bool isFavorite(String mealId) => _favoriteMealIds.contains(mealId);

  Meal? getMeal(String id) {
    for (var x in Apidetail.mealsList) {
      if (id == x.id) return x;
    }
    for (var x in Apidetail.allMeals) {
      if (id == x.id) return x;
    }
    return null;
  }
}
