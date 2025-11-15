import 'package:flutter/material.dart';
import 'package:food_app/FavoriteProvider.dart';
import 'package:food_app/screen/siginUp.dart';
import 'package:food_app/widget/routes.dart';
import 'package:food_app/widget/textfieldW.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../database_helper.dart';

class Login extends StatefulWidget {
  Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController cont = TextEditingController();

  TextEditingController cont2 = TextEditingController();

  final dbHelper = DatabaseHelper();
  _login() async {
    final db = DatabaseHelper();
    final user = await db.getUser(cont.text, cont2.text);

    if (user != null) {
      await db.saveCurrentUser(
        user['firstName'],
        user['lastName'],
        user['email'],
      );

      final favoriteProvider = FavoriteProvider();
      await favoriteProvider.loadFavorites();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // صورة
              Image.asset(
                'assets/pngtree-a-chef-holding-hamburger-and-fries-png-image_20111871.png',
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20.0,
                  vertical: 10,
                ),
                child: Textfieldw(
                  con: cont,
                  text: 'Email',
                  isPassword: false,
                  validator: (email) {
                    if (email!.contains('@') && email.contains('.'))
                      return null;
                    return 'Enter a Valid Email';
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20.0,
                  vertical: 5,
                ),
                child: Textfieldw(
                  text: 'Password',
                  isPassword: true,
                  con: cont2,
                  validator: (password) {
                    if (password!.length >= 8) return null;
                    return 'Week password';
                  },
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, Routes.signup);
                },
                child: Text('Did/nt have an account?'),
              ),
              TextButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    var user = await dbHelper.getUser(cont.text, cont2.text);
                    if (user != null) {
                      int userId = user['id'];
                      _login();
                      Navigator.pushReplacementNamed(
                        context,
                        Routes.navig,
                        arguments: userId,
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Email or password incorrect ❌'),
                        ),
                      );
                    }
                  }
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 10, horizontal: 100),
                  shape: ContinuousRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  backgroundColor: const Color(0XFFE23E3E),
                ),
                child: Text(
                  'Sign In',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
