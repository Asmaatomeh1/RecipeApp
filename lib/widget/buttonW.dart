import 'package:flutter/material.dart';
import 'package:food_app/ApiDetail.dart';
import 'package:food_app/screen/home.dart';

class Buttonw extends StatefulWidget {
  Buttonw({
    super.key,
    required this.text,
    this.col1 = const Color.fromARGB(255, 247, 246, 246),
    this.col2 = const Color(0XFFE23E3E),
  });
  // var list = ['Noodles', 'Salad', 'Breakfast', 'Lunch', 'Dinner'];
  String text;
  Color col1;
  Color col2;
  @override
  State<Buttonw> createState() => _ButtonwState();
}

void change() {}

class _ButtonwState extends State<Buttonw> {
  @override
  //  Color col1 = Color.fromARGB(255, 247, 246, 246);
  //Color col2 = Color(0XFFE23E3E);
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        setState(() {
          fetch();
          if (widget.col1 == Color(0XFFE23E3E)) {
            widget.col1 = Color.fromARGB(255, 247, 246, 246);
            widget.col2 = Color(0XFFE23E3E);
          } else {
            widget.col1 = Color(0XFFE23E3E);
            widget.col2 = Colors.white;
          }
        });
      },

      style: TextButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 0, horizontal: 15),
        shape: ContinuousRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        backgroundColor: widget.col1,
      ),
      child: Text(
        widget.text,
        style: TextStyle(
          color: widget.col2,
          fontSize: 15,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  fetch() async {
    //setState(() async {
    Home.meals = await Apidetail.fetchMeals(widget.text);
    // });
  }
}
