// // import 'package:calculator/widget/button.dart';
// import 'package:calculator/widget/conversion_button.dart';
// import 'package:flutter/material.dart';
// import 'package:conversion_units/conversion_units.dart' as conversion;

// class ThermostatScreen extends StatefulWidget {
//   const ThermostatScreen({super.key});

//   @override
//   State<ThermostatScreen> createState() => _ThermostatScreenState();
// }

// class _ThermostatScreenState extends State<ThermostatScreen> {
//   @override
//   Widget build(BuildContext context) {
//     Size size = MediaQuery.of(context).size;
//     print(conversion.Celsius.toFahrenheit(12.0));
//     Row categoryButton(List texts) => Row(
//           // mainAxisAlignment: MainAxisAlignment.,
//           children: [
//             button(context, texts[0], Colors.black, size),
//             button(context, texts[1], Colors.black, size),
//             texts[2] != ""
//                 ? button(context, texts[2], Colors.black, size)
//                 : Container(),
//             texts[3] != ""
//                 ? (button(context, texts[3], Colors.white, size))
//                 : Container(),
//           ],
//         );
//     return Scaffold(
//       appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
//       body:
//           Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
//         Container(
//           padding: EdgeInsets.all(10),
//           margin: EdgeInsets.only(top: 30),
//           child: Column(children: [
//             ListTile(
//               minLeadingWidth: 200,
//               leading: Text("288"),
//               title: ListTile(
//                   onTap: () {},
//                   title: Row(
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       Text("Celsius"),
//                       Container(
//                           margin: EdgeInsets.only(top: 3.4),
//                           child: Icon(Icons.keyboard_arrow_right))
//                     ],
//                   )),
//             ),
//             SizedBox(height: 10),
//             ListTile(
//               title: Row(
//                 children: [
//                   Text("Fahrenheit"),
//                   Container(
//                       margin: EdgeInsets.only(top: 3.4),
//                       child: Icon(Icons.keyboard_arrow_right))
//                 ],
//               ),
//             )
//           ]),
//         ),
//         Container(
//           padding: EdgeInsets.all(5),
//           child: Column(children: [
//             categoryButton(["7", "8", "9", "⊏"]),
//             SizedBox(height: 15),
//             categoryButton(["4", "5", "6", "⌫"]),
//             SizedBox(height: 15),
//             categoryButton(["1", "2", "3", ""]),
//             SizedBox(height: 15),
//             categoryButton(["00", "0", ".", ""]),
//             SizedBox(height: 15),
//           ]),
//         )
//       ]),
//     );
//   }
// }
