// import 'package:calculator/provider/calculator_provider.dart';
import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

Widget button(
    BuildContext context, String buttonText, Color buttonColor, Size size) {
  return Container(
      margin: EdgeInsets.only(left: 20),
      height: 54,
      width: 55,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(
            color: Color.fromARGB(255, 169, 169, 169),
            spreadRadius: -4,
            blurRadius: 10,
            offset: Offset(3, 3),
          ),
          BoxShadow(
            color: Color.fromARGB(255, 254, 253, 255),
            spreadRadius: .8,
            blurRadius: 4,
            offset: Offset(-3, -3),
          ),
        ],
        color: buttonColor == Color(0xffffffff)
            ? Colors.black
            : Color.fromARGB(255, 242, 243, 247),
      ),
      child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: buttonColor == Color(0xffffffff)
                  ? Colors.black
                  : Color.fromARGB(255, 242, 243, 247),
              borderRadius: BorderRadius.circular(13)),
          child: TextButton(
              clipBehavior: Clip.none,
              onPressed: () {},
              style: const ButtonStyle(alignment: Alignment.topCenter),
              child: Text(
                  buttonText.length > 1
                      ? buttonText.replaceAll("(", "")
                      : buttonText,
                  style: TextStyle(
                      fontSize: buttonText == "⌫" ? 18 : 24.0,
                      fontWeight: FontWeight.normal,
                      overflow: TextOverflow.fade,
                      color: buttonColor,
                      height: 2)))));
}
