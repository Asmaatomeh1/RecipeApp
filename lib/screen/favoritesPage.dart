import 'package:flutter/material.dart';
import 'package:food_app/FavoriteProvider.dart';
import 'package:food_app/Meal.dart';
import 'package:food_app/style.dart';
import 'package:food_app/widget/MealDetailPage.dart';
import 'package:provider/provider.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteProvider = Provider.of<FavoriteProvider>(context);

    return Scaffold(
      backgroundColor: Style.backgroundcol,
      appBar: AppBar(
        title: Text(
          'My Favorites',
          style: TextStyle(
            color: Style.titlecol,
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
        backgroundColor: Style.backgroundcol,
      ),
      body: FavoriteProvider.favoriteMealIds.isEmpty
          ? Center(
              child: Text(
                'No favorites yet',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Style.titlecol,
                ),
              ),
            )
          : GridView(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                crossAxisSpacing: 10,
                mainAxisSpacing: 20,
                childAspectRatio: 1.5,
              ),
              children: FavoriteProvider.favoriteMealIds.map((id) {
                final meal = favoriteProvider.getMeal(id);
                if (meal == null) return const SizedBox();
                return InkWell(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Style.cardcol,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: 200,
                            width: 380,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: NetworkImage(meal.image),
                                fit: BoxFit.cover,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          SizedBox(
                            height: 50,
                            width: 300,
                            child: Text(
                              meal.name,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Text('${meal.category} • ${meal.area}'),
                        ],
                      ),
                    ),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Mealdetailpage(meal: meal),
                      ),
                    );
                  },
                );
              }).toList(),
            ),
    );
  }
}
