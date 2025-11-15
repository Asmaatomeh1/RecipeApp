import 'package:flutter/material.dart';
import 'package:food_app/FavoriteProvider.dart';
import 'package:food_app/style.dart';
import '../database_helper.dart';
import 'package:food_app/widget/routes.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String? name;
  String? email;
  getUser() async {
    final db = DatabaseHelper();
    final currentUser = await db.getCurrentUser();

    if (currentUser != null) {
      setState(() {
        name = currentUser['name'] ?? '1234';
        email = currentUser['email'] ?? '12345';
      });

      print(currentUser['name']);
      print(currentUser['email']);
    }
  }

  Logout() async {
    final favoriteProvider = FavoriteProvider();
    await favoriteProvider.saveFavorites();
  }

  @override
  void initState() {
    super.initState();
    getUser();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Style.backgroundcol,
      appBar: AppBar(
        backgroundColor: Style.backgroundcol,
        elevation: 0,
        title: Text(
          " Profile",
          style: TextStyle(
            color: Style.titlecol,
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              // الخلفية
              Container(
                height: 180,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color.fromARGB(255, 247, 244, 244),
                      Color.fromARGB(255, 99, 97, 97),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),

              Positioned(
                bottom: -40,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 5),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const CircleAvatar(
                    radius: 55,
                    backgroundImage: NetworkImage(
                      'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
                    ),
                    backgroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 60),

          Text(
            name ?? '',
            style: TextStyle(
              fontSize: 35,
              fontWeight: FontWeight.bold,
              color: Style.titlecol,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            email ?? '',
            style: const TextStyle(fontSize: 25, color: Colors.grey),
          ),

          const SizedBox(height: 30),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 200),
            child: ElevatedButton.icon(
              onPressed: () async {
                await Logout();
                final db = DatabaseHelper();
                await db.clearCurrentUser();

                FavoriteProvider.favoriteMealIds.clear();
                if (!mounted) return;
                Navigator.pushReplacementNamed(context, '/login');
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: Style.catacol,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 4,
              ),
              icon: const Icon(Icons.logout),
              label: const Text(
                'Logout',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
