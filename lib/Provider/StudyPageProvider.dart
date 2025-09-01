import 'package:flutter/material.dart';

class StudyPageProvider extends ChangeNotifier {
  bool isOnline = true;

  void toggleOnline(bool value) {
    isOnline = value;
    print("StudyPage Online Mode: $isOnline"); 
    notifyListeners();
  }
}
