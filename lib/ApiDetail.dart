import 'dart:convert';
import 'package:food_app/Meal.dart';
import 'package:http/http.dart' as http;

class Apidetail {
  static late List<Meal> meals;
  static late List<Meal> allMeals;
  static late List<Meal> mealsList;

  static Future<List<Meal>> fetchMeals(String category) async {
    final response = await http.get(
      Uri.parse(
        'https://www.themealdb.com/api/json/v1/1/filter.php?c=$category',
      ),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final mealsListData = data['meals'] as List;
      meals = mealsListData.map((json) => Meal.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load meals');
    }
    return meals;
  }

  static Future<void> fetchMealsRes() async {
    final response = await http.get(
      Uri.parse('https://www.themealdb.com/api/json/v1/1/search.php?s='),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final mealsListData = data['meals'] as List;
      meals = mealsListData.map((json) => Meal.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load meals');
    }
    mealsList = meals;
  }

  static Future<void> fetchAllMeals() async {
    List<String> categories = [
      'Beef',
      'Breakfast',
      'Chicken',
      'Dessert',
      'Goat',
      'Lamb',
      'Miscellaneous',
      'Pasta',
      'Pork',
      'Seafood',
      'Side',
      'Starter',
      'Vegan',
      'Vegetarian',
    ];

    allMeals = [];

    for (String category in categories) {
      final list = await fetchMeals(category);
      allMeals.addAll(list);
    }
  }
}
