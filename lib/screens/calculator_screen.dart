import 'package:calc/provider/calculator_provider.dart';
import 'package:calc/provider/genral_option.dart';
import 'package:calc/widget/button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 242, 243, 247),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        elevation: 0,
        leadingWidth: 100,
        leading: Row(children: [
          SizedBox(width: 7),
          SizedBox(
              width: 37,
              child: IconButton(
                  onPressed: () {
                    context.read<GenralOption>().changeHistoryhOpen();
                  },
                  alignment: Alignment.topLeft,
                  icon: Icon(Icons.history))),
        ]),
        actions: [
        Consumer<GenralOption>(
          builder: (context, value, child) =>IconButton(onPressed: (){
            value.changeScientific();
          }, icon: Icon(value.isScientific? Icons.calculate:Icons.calculate_outlined)) ,
        ),
        ],
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Consumer<GenralOption>(
              builder: (context, value, child) => Container(
                  margin: EdgeInsets.only(bottom: 40),
                  width: size.width - 20,
                  height: value.isScientific ? 130 : 170,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: const [
                        BoxShadow(
                          color: Color.fromARGB(255, 169, 169, 169),
                          spreadRadius: -6,
                          blurRadius: 10,
                        ),
                        BoxShadow(
                          color: Color.fromARGB(255, 242, 243, 247),
                          spreadRadius: -4,
                          blurRadius: 0,
                        ),
                      ]),
                  child: Padding(
                    padding: const EdgeInsets.only(right: 20.0, bottom: 30),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextFormField(
                              keyboardType: TextInputType.none,
                              focusNode: context
                                  .watch<CalculatorProvider>()
                                  .myFocusNode,
                              autofocus: true,
                              controller: context
                                  .watch<CalculatorProvider>()
                                  .resultController,
                              cursorColor: Colors.black,
                              cursorHeight: 32,
                              decoration: InputDecoration(
                                border: InputBorder.none,
                              ),
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                  fontSize: 20,
                                  color: Color.fromARGB(255, 163, 166, 176),
                                  fontWeight: FontWeight.w600)),
                          Text(context.watch<CalculatorProvider>().result,
                              style: TextStyle(
                                  fontSize: 25, fontWeight: FontWeight.w700)),
                        ]),
                  )),
            ),
            Consumer<CalculatorProvider>(builder: (context, value, child) {
              return SizedBox(
                child: Stack(
                  children: [
                    SizedBox(
                      child: Consumer<GenralOption>(
                        builder: (context, v, child) => Padding(
                          padding: EdgeInsets.only(
                              right: 15,
                              bottom: 15,
                              left: (v.isScientific ? 15 : 0)),
                          child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                v.isScientific
                                    ? (value.isInv
                                        ? RowOfButtonWithBlackBackGround(texts: [
                                            "sin(",
                                            "cos(",
                                            "tan(",
                                            "<<",
                                            ">>"
                                          ], )
                                        : RowOfButtonWithBlackBackGround(texts: [
                                            "sin⁻¹(",
                                            "cos⁻¹(",
                                            "tan⁻¹(",
                                            "<<",
                                            ">>"
                                          ], ))
                                    : Container(),
                                SizedBox(height: 15),
                                v.isScientific
                                    ? (value.isInv
                                        ? RowOfButtonWithBlackBackGround(
                                           texts:  ["|X|", "ln(", "(", ")", "inv"],
                                            )
                                        : RowOfButtonWithBlackBackGround(texts: 
                                            ["10^", "eˣ", "(", ")", "inv"],
                                            ))
                                    : Container(),
                                SizedBox(height: 15),
                                RowOfButtonWithBlackBackGround(texts: 
                                    ["!", "⊏", "%", "⌫", "÷"], ),
                                const SizedBox(height: 15),
                                RowOfButton(texts: ["^", "7", "8", "9", "×"], ),
                                SizedBox(height: 15),
                                RowOfButton(texts: [
                                  value.isInv ? "√" : "x²",
                                  "4",
                                  "5",
                                  "6",
                                  "-"
                                ], ),
                                SizedBox(height: 15),
                                RowOfButton(texts: ["π", "1", "2", "3", "+"], ),
                                SizedBox(height: 15),
                                RowOfButton(texts: 
                                    ["e", "00", "0", ".", "="], ),
                              ]),
                        ),
                      ),
                    ),
                    Consumer<GenralOption>(
                      builder: (context, v, child) => Positioned(
                        top: v.isScientific ? -40 : 0,
                        left: v.isHistoryhOpen ? 0 : -size.width - 100,
                        child: Container(
                          margin: EdgeInsets.only(top: 28),
                          padding:
                              EdgeInsets.symmetric(horizontal: 5, vertical: 9),
                          width: size.width - 100,
                          color: Colors.white,
                          child: Column(
                            children: [
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    IconButton(
                                        onPressed: () {
                                          context
                                              .read<CalculatorProvider>()
                                              .clearHistory();
                                        },
                                        icon: Icon(
                                            Icons.cleaning_services_outlined)),
                                    IconButton(
                                        onPressed: () {
                                          context
                                              .read<GenralOption>()
                                              .changeHistoryhOpen();
                                        },
                                        icon: Icon(Icons.clear))
                                  ]),
                              Consumer<CalculatorProvider>(
                                builder: (context, value, child) => Container(
                                  width: size.width - 90,
                                  height: v.isScientific
                                      ? size.height * .554
                                      : size.height * .504,
                                  padding: EdgeInsets.only(bottom: 30),
                                  child: ListView.builder(
                                    shrinkWrap: true,
                                    itemCount: value.history.length,
                                    itemBuilder: (context, index) => ListTile(
                                      onTap: () {
                                        value.addResultAndText(
                                            value.history[index]);
                                      },
                                      title: Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 5),
                                        child: Text(
                                            value.history[index]["calculato"],
                                            style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black
                                                    .withOpacity(.4))),
                                      ),
                                      subtitle: Text(
                                        value.history[index]["result"],
                                        style: TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.w800),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
