import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';

class GenralOption with ChangeNotifier, DiagnosticableTreeMixin {
  // bool isSin = false;
  bool isScientific = false;
  bool isHistoryhOpen = false;
  void changeScientific() {
    isScientific = !isScientific;
    notifyListeners();
  }

  void changeHistoryhOpen() {
    isHistoryhOpen = !isHistoryhOpen;
    notifyListeners();
  }
}
