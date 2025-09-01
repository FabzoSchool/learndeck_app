import 'package:flutter/material.dart';

class AllClassesProvider extends ChangeNotifier {
  // 🔹 Classes list
  final List<Map<String, dynamic>> classes = [
    {"title": "All content", "count": 1},
    {"title": "INTRODUCTION", "count": 2},
  ];

  // 🔹 Subjects list
  final List<Map<String, String>> subjects = [
    {"title": "NOTICE", "chapter": "1 Chapter", "image": "assets/chapter.png"},
    {"title": "MALAYALAM", "chapter": "1 Chapter", "image": "assets/malayalam.jpg"},
    {"title": "CHEMISTRY", "chapter": "3 Chapter", "image": "assets/chemistry.jpg"},
    {"title": "ENGLISH", "chapter": "1 Chapter", "image": "assets/english.jpg"},
    {"title": "PSYCHOLOGY & PEDAGOGY", "chapter": "4 Chapter", "image": "assets/psychology.jpg"},
    {"title": "PHYSICS", "chapter": "0 Chapter", "image": "assets/physics.jpg"},
  ];

  // 🔹 For AllContentScreen tabs
  int selectedTab = 0;

  void changeTab(int index) {
    selectedTab = index;
    notifyListeners();
  }

  // 🔹 Data for each tab
  final List<Map<String, String>> lectures = [
    {"title": "INTRODUCTION", "date": "23 Apr 2025", "duration": "00:37:20"},
    {"title": "Chapter 1 - Basics", "date": "24 Apr 2025", "duration": "00:45:00"},
  ];

  final List<String> notes = [
    "INTRODUCTION",
    "Chapter 1 - Basics",
    "Chapter 2 - Advanced",
  ];

  final List<String> dpps = [];
  final List<String> dppPdfs = [];

  // 🔹 Purchase Dialog
  void showPurchaseDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          content: const Text(
            "Purchase the batch to unlock all the content.",
            style: TextStyle(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Purchase clicked")),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              child: const Text("Purchase", style: TextStyle(color: Colors.white)),
            ),
          ],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        );
      },
    );
  }
}
