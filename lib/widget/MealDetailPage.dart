import 'package:flutter/material.dart';
import 'package:food_app/ApiDetail.dart';
import 'package:food_app/FavoriteProvider.dart';
import 'package:food_app/Meal.dart';
import 'package:food_app/style.dart';
import 'package:provider/provider.dart';

class Mealdetailpage extends StatefulWidget {
  Mealdetailpage({super.key, required this.meal});
  Meal meal;

  @override
  State<Mealdetailpage> createState() => _MealdetailpageState();
}

class _MealdetailpageState extends State<Mealdetailpage> {
  IconData ico = Icons.favorite_border;

  @override
  void initState() {
    super.initState();
  }

  Widget build(BuildContext context) {
    final favoriteProvider = Provider.of<FavoriteProvider>(context);
    return Scaffold(
      backgroundColor: Style.backgroundcol,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Style.titlecol),
        ),
        title: Text(
          widget.meal.name,
          style: TextStyle(
            color: Style.titlecol,
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
        backgroundColor: Style.backgroundcol,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 300,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(widget.meal.image),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            //Image.network(meal.image),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 250,
                      child: Text(
                        '${widget.meal.name}',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: Style.titlecol,
                        ),
                      ),
                    ),
                    Text(
                      '${widget.meal.tags ?? ''}',
                      style: TextStyle(color: Style.titlecol),
                    ),
                  ],
                ),

                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        setState(() {
                          favoriteProvider.toggleFavorite(widget.meal.id);
                          //addFav(widget.meal);
                        });
                        //favoriteProvider.toggleFavorite(widget.meal.id);
                      },

                      icon: Icon(
                        favoriteProvider.isFavorite(widget.meal.id)
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: Color(0XFFE23E3E),
                      ),
                    ),

                    Text(
                      'Favorite',
                      style: TextStyle(
                        fontSize: 18,
                        color: Style.titlecol,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  height: 80,
                  decoration: BoxDecoration(
                    color: Style.cardcol,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  margin: const EdgeInsets.all(8),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Category',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: Style.titlecol,
                        ),
                      ),
                      Text(
                        '${widget.meal.category}',
                        style: TextStyle(fontSize: 15, color: Style.titlecol),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    height: 80,
                    decoration: BoxDecoration(
                      color: Style.cardcol,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    margin: const EdgeInsets.all(10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.location_on,
                              color: Color(0XFFE23E3E),
                              size: 20,
                            ),

                            Text(
                              'Area',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          '${widget.meal.area}',
                          style: TextStyle(fontSize: 15, color: Style.titlecol),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  height: 80,
                  decoration: BoxDecoration(
                    color: Style.cardcol,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  margin: const EdgeInsets.all(10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    //mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        'Ingredients Count',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Style.titlecol,
                        ),
                      ),
                      Text(
                        '${widget.meal.ingredients.length}',
                        style: TextStyle(fontSize: 15),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Text(
              'Ingredients:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 30,
                color: Style.titlecol,
              ),
            ),
            SizedBox(height: 20),
            ...widget.meal.ingredients.entries.map(
              (e) => Container(
                padding: const EdgeInsets.all(8),
                height: 80,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Style.cardcol,
                  borderRadius: BorderRadius.circular(15),
                ),

                margin: const EdgeInsets.all(10),
                child: ListTile(
                  title: Text(
                    e.key,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Style.titlecol,
                    ),
                  ),
                  trailing: Text(
                    e.value,
                    style: TextStyle(fontSize: 15, color: Style.titlecol),
                  ),
                ),
              ),
              // Text('${e.key} - ${e.value}'),
            ),
            SizedBox(height: 30),
            Text(
              'Instructions:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 30,
                color: Style.titlecol,
              ),
            ),
            SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(8),
              // height: 80,
              decoration: BoxDecoration(
                color: Style.cardcol,
                borderRadius: BorderRadius.circular(15),
              ),

              child: Text(
                '${widget.meal.instructions}',
                style: TextStyle(fontSize: 20, color: Style.titlecol),
              ),
            ),
          ],
        ),
      ),
    );
  }

  addFav(Meal meal) {
    setState(() {
      if (ico != Icons.favorite)
        ico = Icons.favorite;
      else
        ico = Icons.favorite_border;
    });
  }

  fetch() async {
    await Apidetail.fetchAllMeals();
  }
}
