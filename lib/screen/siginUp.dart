import 'package:flutter/material.dart';
import '../database_helper.dart';
import 'package:food_app/widget/routes.dart';
import 'package:food_app/widget/textfieldW.dart';

class Siginup extends StatelessWidget {
  Siginup({super.key});

  TextEditingController cont1 = TextEditingController(); // First Name
  TextEditingController cont2 = TextEditingController(); // Last Name
  TextEditingController cont3 = TextEditingController(); // Email
  TextEditingController cont4 = TextEditingController(); // Password
  TextEditingController cont5 = TextEditingController(); // Confirm Password

  final _formkey = GlobalKey<FormState>();
  final dbHelper = DatabaseHelper();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _formkey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 20),
                // صورة
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20.0),
                  child: Image.asset(
                    'assets/sign-up-illustration-svg-download-png-6430773.webp',
                    width: 300,
                    height: 300,
                  ),
                ),

                // First & Last Name
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 180,
                      height: 50,
                      child: Textfieldw(
                        con: cont1,
                        text: 'First Name',
                        isPassword: false,
                        validator: (name) {
                          return name!.length >= 3
                              ? null
                              : 'Enter a valid name';
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    SizedBox(
                      width: 180,
                      height: 50,
                      child: Textfieldw(
                        con: cont2,
                        text: 'Last Name',
                        isPassword: false,
                        validator: (name) {
                          return name!.length >= 3
                              ? null
                              : 'Enter a valid name';
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),
                // Email
                SizedBox(
                  width: 390,
                  child: Textfieldw(
                    con: cont3,
                    text: 'Email',
                    isPassword: false,
                    validator: (email) {
                      if (email!.contains('@') && email.contains('.'))
                        return null;
                      return 'Enter a valid email';
                    },
                  ),
                ),
                const SizedBox(height: 20),
                // Password
                SizedBox(
                  width: 390,
                  child: Textfieldw(
                    con: cont4,
                    text: 'Password',
                    isPassword: true,
                    validator: (pass) {
                      if (pass!.length >= 8) return null;
                      return 'Password must be at least 8 chars';
                    },
                  ),
                ),
                const SizedBox(height: 20),
                // Confirm Password
                SizedBox(
                  width: 390,
                  child: Textfieldw(
                    con: cont5,
                    text: 'Confirm Password',
                    isPassword: true,
                    validator: (pass) {
                      if (pass == cont4.text) return null;
                      return 'Passwords do not match';
                    },
                  ),
                ),

                TextButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, Routes.login);
                  },
                  child: const Text('Already have an account?'),
                ),

                const SizedBox(height: 10),
                TextButton(
                  onPressed: () async {
                    if (_formkey.currentState!.validate()) {
                      String firstName = cont1.text;
                      String lastName = cont2.text;
                      String email = cont3.text;
                      String password = cont4.text;

                      bool exists = await dbHelper.checkEmailExists(email);
                      if (exists) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Email already exists ❌'),
                          ),
                        );
                        return;
                      }

                      await dbHelper.insertUser(
                        firstName,
                        lastName,
                        email,
                        password,
                      );

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Account created successfully ✅'),
                        ),
                      );

                      Navigator.pushReplacementNamed(context, Routes.login);
                    }
                  },
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 100,
                    ),
                    shape: ContinuousRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    backgroundColor: const Color(0XFFE23E3E),
                  ),
                  child: const Text(
                    'Sign up',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
