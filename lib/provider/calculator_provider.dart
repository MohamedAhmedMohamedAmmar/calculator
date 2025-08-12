import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class CalculatorProvider with ChangeNotifier, DiagnosticableTreeMixin {
  String opration = "0";
  String result = "0";
  List<Map> history = [];
  bool isInv = false;
  TextEditingController resultController = TextEditingController();
  FocusNode myFocusNode = FocusNode();
  void removeCharacter(int position) {
    if (opration.isNotEmpty && resultController.text != "0") {
      if (resultController.text.length == 1) {
        resultController.text = "0";
      } else if (position == resultController.text.length) {
        resultController.text =
            resultController.text.substring(0, position - 1);
      } else if (position != resultController.text.length) {
        resultController.text =
            resultController.text.substring(0, position - 1) +
                resultController.text.substring(position);
      }
    }
  }

  void addString(String text, int position) {
    text = text.contains("eˣ") ? text.replaceAll("eˣ", "exp(") : text;
    text = text.contains("x²") ? text.replaceAll("x²", "²") : text;
    text = text.contains("|X|") ? text.replaceAll("|X|", "abs(") : text;
    position = position == -1 ? resultController.text.length : position;
    if (resultController.text == "0") {
      if (!(text == "0" || text == "00")) {
        resultController.text = text;
      }
    } else {
      resultController.text = resultController.text.substring(0, position) +
          text +
          resultController.text.substring(position);
    }
  }

  void changeCursorPosition(int position) {
    resultController.selection =
        TextSelection.fromPosition(TextPosition(offset: position));
  }

  void addCharacter(String text) {
    // text != "+" && text != "-" && text != "%" && text != "×" && text != "-";
    try {
      int position = resultController.selection.base.offset;
      switch (text) {
        case "⌫":
          removeCharacter(position);
          changePosition(position, text);
          break;
        case "⊏":
          resultController.text = "0";
          result = "";
          changePosition(0, text);
          break;
        case "inv":
          isInv = !isInv;
          notifyListeners();
          break;
        case "<<":
          position -= 3;
          changePosition(position, text);
          notifyListeners();
          break;
        case ">>":
          changePosition(position - 1, text);
          notifyListeners();
          break;
        case "=":
          if (resultController.text.length > 2) {
            String equal = resultController.text.replaceAll('÷', '/');
            equal = equal.replaceAll("×", "*");
            equal = equal.replaceAll("e", "2.7182818284590");
            equal = equal.replaceAll("√", "sqrt");
            equal = equal.replaceAll("sin⁻¹", "arcsin");
            equal = equal.replaceAll("cos⁻¹", "arccos");
            equal = equal.replaceAll("tan⁻¹", "arctan");
            equal = equal.replaceAll("exp", "e^").replaceAll("xp", "^");
            equal = equal.replaceAll("²", "^2");
            equal = equal.replaceAll("%", "/100");
            equal = equal.replaceAll("π", "3.1415926535897932384626433832795");
            Parser p = Parser();
            Expression exp = p.parse(equal);
            ContextModel cm = ContextModel();
            result = '${(exp.evaluate(EvaluationType.REAL, cm))}';
            notifyListeners();
            if (history.isNotEmpty) {
              history.forEach((element) {
                if (!(element["calculato"] == resultController.text)) {
                  history.add(
                      {"calculato": resultController.text, "result": result});
                }
              });
            } else {
              history
                  .add({"calculato": resultController.text, "result": result});
            }
            setData();
          }
          break;
        default:
          addString(text, position);
          changePosition(position, text);
      }
      notifyListeners();
    } catch (e) {
      changePosition(resultController.text.length - 1, text);
    }
  }

  void changePosition(int position, String text) {
    try {
      if (!(resultController.text == "0")) {
        position = position == -1 ? resultController.text.length : position;
        if (position == 0 && resultController.text.length == 1) {
          changeCursorPosition(resultController.text.length);
        } else {
          changeCursorPosition(
              text == "⌫" ? position - 1 : position + text.length);
        }
      } else {
        changeCursorPosition(1);
      }
    } catch (e) {
      print(e);
    }
    myFocusNode.requestFocus();
  }

  void addResultAndText(Map map) {
    resultController.text = map["calculato"];
    result = map["result"];
    notifyListeners();
  }

  void clearHistory() {
    history.clear();
    notifyListeners();
    setData();
  }

  void setData() async {

    List<dynamic> datasetStrings =
        history.map((dataPoint) => jsonEncode(dataPoint)).toList();
  }
}
