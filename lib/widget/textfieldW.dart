import 'package:flutter/material.dart';

class Textfieldw extends StatelessWidget {
  Textfieldw({
    super.key,
    required this.con,
    required this.text,
    required this.validator,
    required this.isPassword,
  });
  String text;
  TextEditingController con = TextEditingController();
  final bool isPassword;
  String? Function(String?)? validator;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: con,
      validator: validator,
      decoration: InputDecoration(
        fillColor: const Color.fromARGB(121, 215, 214, 214),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),

        filled: true,
        hintText: text,
      ),
    );
  }
}
