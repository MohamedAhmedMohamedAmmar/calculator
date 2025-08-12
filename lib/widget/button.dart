import 'package:calc/provider/calculator_provider.dart';
import 'package:calc/provider/genral_option.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
class RowOfButton extends StatelessWidget {
  RowOfButton({super.key ,required this.texts});
List<String> texts;
  @override
  Widget build(BuildContext context) {
  Size size = MediaQuery.of(context).size;
  bool isSin = context.watch<GenralOption>().isScientific;
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
    isSin ? Button(buttonText:  texts[0],buttonColor: Colors.black,size:  size) : Container(),
    ...texts.sublist(1,texts.length-1).map((e) => Button(buttonText: e,buttonColor: Colors.black,size:  size)),
    // Button(buttonText: texts[1],buttonColor: Colors.black,size: size),
    // Button(buttonText: texts[2],buttonColor: Colors.black,size: size),
    // Button(buttonText: texts[3],buttonColor: Colors.black,size: size),
    Button(buttonText: texts[texts.length-1],buttonColor: Colors.white,size: size),
  ]);
  }
}
class RowOfButtonWithBlackBackGround extends StatelessWidget {
  RowOfButtonWithBlackBackGround({super.key ,required this.texts});
List<String> texts;
  @override
  Widget build(BuildContext context) {
  Size size = MediaQuery.of(context).size;
  bool isSin = context.watch<GenralOption>().isScientific;
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
    isSin ? Button(buttonText:  texts[0],buttonColor: Colors.white,size:  size) : Container(),
    ...texts.sublist(1).map((e) =>Button(buttonText:  e,buttonColor: Colors.white,size:  size))
  ]);
  }
}
class Button extends StatelessWidget {
   Button({super.key,required this.buttonText,required this.buttonColor,required this.size});
  String buttonText;
  Color buttonColor;
   Size size;

  @override
  Widget build(BuildContext context) {
  bool isSin = context.watch<GenralOption>().isScientific;
    return Container(
    height: isSin ? 50 : 67,
    width: isSin ? 56 : 65,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      boxShadow: const [
        BoxShadow(
          color: Color.fromARGB(255, 169, 169, 169),
          spreadRadius: -4,
          blurRadius: 10,
          offset: Offset(3, 3), // changes position of shadow
        ),
        BoxShadow(
          color: Color.fromARGB(255, 254, 253, 255),
          spreadRadius: .8,
          blurRadius: 4,
          offset: Offset(-3, -3), // changes position of shadow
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
          onPressed: () {
            context.read<CalculatorProvider>().addCharacter(buttonText);
          },
          style: const ButtonStyle(
            alignment: Alignment.topCenter,
          ),
          child: Container(
            padding: EdgeInsets.only(bottom: 3),
            child: Text(
              buttonText.length > 1
                  ? buttonText.replaceAll("(", "")
                  : buttonText,
              style: TextStyle(
                  fontSize: isSin
                      ? (buttonText == "⌫"
                          ? 14
                          : buttonText.contains("⁻¹")
                              ? 14.0
                              : 15)
                      : (buttonText == "⌫" ? 18 : 24.0),
                  fontWeight: FontWeight.normal,
                  overflow: TextOverflow.fade,
                  color: buttonColor,
                  height: 2),
            ),
          )),
    ),
  );
  }
}
