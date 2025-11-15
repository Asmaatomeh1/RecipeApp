import 'dart:ui';

import 'package:flutter/material.dart';

class Style {
  static const red = Color(0XFFE23E3E);
  static const white = Colors.white;
  static const black = Colors.black;
  static const grey = Colors.grey;
  static var backgroundcol = white;
  static var titlecol = black;
  static var cardcol = const Color.fromARGB(36, 124, 120, 120);
  static var catacol = Color(0XFFE23E3E);
  static var catacol2 = white;
  static var shadow = const Color.fromARGB(95, 246, 193, 193);
  static var navicol = white;
  static changebackgroundcol() {
    if (backgroundcol == white)
      backgroundcol = black;
    else
      backgroundcol = white;
  }

  static changetitlecol() {
    if (titlecol == white)
      titlecol = black;
    else
      titlecol = white;
  }

  static changecardcol() {
    if (cardcol == const Color.fromARGB(36, 124, 120, 120))
      cardcol = const Color.fromARGB(157, 251, 249, 249);
    else {
      cardcol = const Color.fromARGB(36, 124, 120, 120);
    }
  }

  static changecatacol() {
    if (catacol == Color(0XFFE23E3E))
      catacol = const Color.fromARGB(255, 110, 6, 6);
    else
      catacol = Color(0XFFE23E3E);
  }

  static changecatacol2() {
    if (catacol2 == Color.fromARGB(255, 249, 246, 246))
      catacol2 = const Color.fromARGB(141, 116, 114, 114);
    else
      catacol2 = const Color.fromARGB(255, 252, 250, 250);
  }

  static changeShadow() {
    if (shadow == const Color.fromARGB(95, 241, 214, 214))
      shadow = const Color.fromARGB(0, 94, 61, 61);
    else
      shadow = const Color.fromARGB(95, 246, 193, 193);
  }

  static changenavicol() {
    if (navicol == white)
      navicol = const Color.fromARGB(255, 106, 7, 7);
    else
      navicol = white;
  }

  static int ind = 0;
  static changeInd(int val) {
    ind = val;
  }

  static int getInd() {
    return ind;
  }
}
