class Meal {
  final String id;
  final String name;
  final String? category;
  final String? area;
  final String? instructions;
  String image =
      'https://static.vecteezy.com/system/resources/previews/036/289/037/non_2x/delicious-food-corner-minimalist-logo-design-vector.jpg';
  final Map<String, String> ingredients;
  final String? youtube;
  final String? tags;

  Meal({
    required this.id,
    required this.name,
    required this.category,
    required this.area,
    required this.instructions,
    required this.image,
    required this.ingredients,
    this.youtube,
    this.tags,
  });

  factory Meal.fromJson(Map<dynamic, dynamic> json) {
    Map<String, String> ingredients = {};
    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final measure = json['strMeasure$i'];
      if (ingredient != null && ingredient.toString().isNotEmpty) {
        ingredients[ingredient] = measure ?? '';
      }
    }

    return Meal(
      id: json['idMeal'],
      name: json['strMeal'],
      category: json['strCategory'],
      area: json['strArea'],
      instructions: json['strInstructions'],
      image:
          json['strMealThumb'] ??
          'https://static.vecteezy.com/system/resources/previews/036/289/037/non_2x/delicious-food-corner-minimalist-logo-design-vector.jpg',
      youtube: json['strYoutube'],
      tags: json['strTags'],
      ingredients: ingredients,
    );
  }
}
