import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:food_app/ApiDetail.dart';
import 'package:food_app/FavoriteProvider.dart';
import 'package:food_app/Meal.dart';
import 'package:food_app/style.dart';
import 'package:food_app/widget/Mealdetailpage.dart';
import 'package:food_app/widget/routes.dart';
import 'package:provider/provider.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class Home extends StatefulWidget {
  Home({super.key});

  static List<Meal>? meals;
  static List<Meal>? mealsRes;
  static final List<String> mealCategories = [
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
  int ind = Style.ind;
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  //int ind = 0;
  Color col1 = Style.catacol2;
  Color col2 = Style.catacol;

  @override
  void initState() {
    super.initState();
    //fetchList();
    if (Home.mealsRes == null) fetchListRes();
    // fetchListRes();
    if (Home.meals == null) fetch('Beef');
  }

  // fetchList() async {
  //   if (Home.meals == null) {
  //     await Apidetail.fetchAllMeals();
  //     if (!mounted) return;
  //     setState(() {
  //       Home.meals = Apidetail.allMeals;
  //     });
  //   }
  // }

  fetchListRes() async {
    await Apidetail.fetchMealsRes();
    if (!mounted) return;
    setState(() {
      Home.mealsRes = Apidetail.mealsList;
    });
  }

  fetch(String text) async {
    var m = await Apidetail.fetchMeals(text);
    if (!mounted) return;
    setState(() {
      Home.meals = m;
    });
  }

  Color backgroundCol = Style.backgroundcol;
  Color titleCol = Style.titlecol;
  @override
  Widget build(BuildContext context) {
    final favoriteProvider = Provider.of<FavoriteProvider>(context);
    return Scaffold(
      backgroundColor: backgroundCol,
      body: Home.meals == null
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.only(top: 50.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔹 العنوان
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Container(
                        height: 100,
                        width: 280,
                        padding: const EdgeInsets.only(top: 20),
                        child: Text(
                          'Find best recipes for cooking',
                          style: TextStyle(
                            color: titleCol,
                            fontSize: 27,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      // Image.asset('assets/4716881.png', width: 40, height: 40),
                      IconButton(
                        onPressed: () {
                          Navigator.pushNamed(context, Routes.profilepage);
                        },
                        icon: Image.asset(
                          'assets/4716881.png',
                          width: 40,
                          height: 40,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),
                  SizedBox(
                    height: 770,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 60,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              gradient: RadialGradient(
                                center: AlignmentGeometry.directional(
                                  -0.6,
                                  -0.7,
                                ),
                                radius: 4,
                                colors: [
                                  Style.shadow,
                                  const Color.fromARGB(41, 236, 211, 211),
                                ],
                              ),
                            ),
                            padding: const EdgeInsets.only(
                              left: 20.0,
                              bottom: 10,
                            ),
                            child: Row(
                              children: [
                                Text(
                                  'Popular ',
                                  style: TextStyle(
                                    fontSize: 25,
                                    fontWeight: FontWeight.bold,
                                    color: Style.red,
                                  ),
                                ),
                                Text(
                                  'Meals',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Style.titlecol,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 230,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: Home.mealsRes!.length,
                              padding: const EdgeInsets.all(10),
                              itemBuilder: (context, index) {
                                final meal = Home.mealsRes![index];
                                return InkWell(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            Mealdetailpage(meal: meal),
                                      ),
                                    );
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                    ),
                                    child: Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: const Color.fromARGB(
                                          57,
                                          192,
                                          190,
                                          190,
                                        ),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            height: 140,
                                            width: 250,
                                            decoration: BoxDecoration(
                                              // color: Colors.red,
                                              image: DecorationImage(
                                                image: NetworkImage(
                                                  meal.image ?? '',
                                                ),
                                                fit: BoxFit.cover,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                          ),
                                          const SizedBox(height: 5),
                                          Text(
                                            meal.name ?? '',
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                              color: Style.titlecol,
                                            ),
                                          ),
                                          Text(
                                            '${meal.category} • ${meal.area}',
                                            style: TextStyle(
                                              color: Style.titlecol,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),

                          const SizedBox(height: 30),
                          Container(
                            height: 65,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              gradient: RadialGradient(
                                center: AlignmentGeometry.directional(
                                  -0.6,
                                  -0.7,
                                ),
                                radius: 4,
                                colors: [
                                  const Color.fromARGB(95, 235, 171, 171),
                                  const Color.fromARGB(41, 236, 211, 211),
                                ],
                              ),
                            ),
                            padding: const EdgeInsets.only(left: 20.0, top: 10),
                            child: Text(
                              'Catagories',
                              style: TextStyle(
                                color: Style.titlecol,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 15),

                          // 🔹 قائمة التصنيفات
                          SizedBox(
                            height: 50,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: Home.mealCategories.length,
                              itemBuilder: (context, index) {
                                Style.changeInd(widget.ind);
                                final isSelected = index == widget.ind;
                                print('$index. ${widget.ind}');
                                return Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: TextButton(
                                    onPressed: () {
                                      setState(() {
                                        widget.ind = index;
                                      });
                                      fetch(Home.mealCategories[index]);
                                    },
                                    style: TextButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 0,
                                        horizontal: 15,
                                      ),
                                      shape: ContinuousRectangleBorder(
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      backgroundColor: isSelected ? col2 : col1,
                                    ),
                                    child: Text(
                                      Home.mealCategories[index],
                                      style: TextStyle(
                                        color: isSelected ? col1 : col2,
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),

                          const SizedBox(height: 10),

                          // 🔹 شبكة الوجبات
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 20,
                                  mainAxisSpacing: 10,
                                  childAspectRatio: 0.8,
                                ),
                            itemCount: Home.meals!.length,
                            padding: const EdgeInsets.all(10),
                            itemBuilder: (context, index) {
                              final meal = Home.meals![index];
                              return InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          Mealdetailpage(meal: meal),
                                    ),
                                  );
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: const Color.fromARGB(
                                      54,
                                      162,
                                      161,
                                      161,
                                    ),
                                    //Style.cardcol,

                                    // color: const Color.fromARGB(
                                    //   36,
                                    //   124,
                                    //   120,
                                    //   120,
                                    // ),
                                  ),
                                  padding: const EdgeInsets.all(10),

                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        height: 170,
                                        width: 170,
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                            image: NetworkImage(meal.image),
                                            fit: BoxFit.cover,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              overflow: TextOverflow.ellipsis,
                                              meal.name,
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                                color: Style.titlecol,
                                              ),
                                            ),
                                          ),
                                          IconButton(
                                            onPressed: () {
                                              setState(() {
                                                favoriteProvider.toggleFavorite(
                                                  meal.id,
                                                );
                                              });
                                            },

                                            icon: Icon(
                                              favoriteProvider.isFavorite(
                                                    meal.id,
                                                  )
                                                  ? Icons.favorite
                                                  : Icons.favorite_border,
                                              color: Color(0XFFE23E3E),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
