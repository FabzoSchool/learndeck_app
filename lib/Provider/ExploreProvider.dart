import 'package:flutter/material.dart';

class ExploreProvider extends ChangeNotifier {
  int currentTabIndex = 0; 

  void changeTab(int index) {
    currentTabIndex = index;
    print(" Explore Tab changed to: $currentTabIndex");
    notifyListeners();
  }
}
