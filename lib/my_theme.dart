import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyTheme {
  var col = Colors.green;
  static Color splashBkG = Color.fromARGB(255, 222, 248, 248);
  static Color mainColr = const Color.fromRGBO(13, 93, 117, 1);
  static Color lightGrey = const Color.fromRGBO(239, 239, 239, 1);
  static Color darkGrey = const Color.fromRGBO(112, 112, 112, 1);
  static Color mediumGrey = const Color.fromRGBO(132, 132, 132, 1);
  static Color mediumGrey_50 = const Color.fromRGBO(132, 132, 132, .5);
  static Color grey_153 = const Color.fromRGBO(153, 153, 153, 1);
  static Color fontGrey = const Color.fromRGBO(73, 73, 73, 1);
  static Color textfieldGrey = const Color.fromRGBO(209, 209, 209, 1);
  static Color shimmerBase = Colors.grey.shade50;
  static Color shimmerHighlighted = Colors.grey.shade200;
  static Color backGroundScaff = const Color.fromRGBO(230, 232, 235, 1);
  static const MaterialColor kToDark = MaterialColor(
    0xff0d5d75, // 0% comes in here, this will be color picked if no shade is selected when defining a Color property which doesn’t require a swatch.
    <int, Color>{
      50: Color(0xff05242e), //10%
      100: Color(0xff0a495c), //20%
      200: Color(0xff0f6d8a), //30%
      300: Color(0xff1492b8), //40%
      400: Color(0xff19b6e6), //50%
      500: Color(0xff47c5eb), //60%
      600: Color(0xff75d3f0), //70%
      700: Color(0xffa3e2f5), //80%
      800: Color(0xffd1f0fa), //90%
      900: Color(0xffe8f8fc), //100%
    },
  );
}
