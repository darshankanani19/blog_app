import 'package:flutter/material.dart';

class ScreenProvider extends ChangeNotifier {
  int initialIndex = 0;
  void changeIndex(int index) {
    initialIndex = index;
    notifyListeners();
  }

  void resetIndex() {
    initialIndex = 0;
    notifyListeners();
  }
}
