import 'package:flutter/material.dart';

class DescriptionProvider extends ChangeNotifier {
  // ✅ Teachers List
  final List<Map<String, String>> _teachers = [
    {
      "name": "Nisam Sir",
      "subject": "ENGLISH",
      "exp": "1 Yr",
      "image": "assets/teachers.png"
    },
    {
      "name": "Faris Sir",
      "subject": "ENGLISH",
      "exp": "8 Yr",
      "image": "assets/teachers.png"
    },
    {
      "name": "Sumi Miss",
      "subject": "ENGLISH",
      "exp": "2 Yr",
      "image": "assets/teachers.png"
    },
    {
      "name": "Sajimol Ma'am",
      "subject": "MALAYALAM",
      "exp": "5 Yr",
      "image": "assets/teachers.png"
    },
    {
      "name": "Liya Ma'am",
      "subject": "ENGLISH",
      "exp": "3 Yr",
      "image": "assets/teachers.png"
    },
  ];

  List<Map<String, String>> get teachers => _teachers;

  // ✅ Schedules List
  final List<Map<String, dynamic>> _schedules = [
    {"title": "NOTICE", "icon": Icons.notifications},
    {"title": "ENGLISH", "icon": Icons.menu_book},
    {"title": "MALAYALAM", "icon": Icons.language},
    {"title": "PSYCHOLO...", "icon": Icons.psychology},
    {"title": "CHEMISTRY", "icon": Icons.science},
    {"title": "PHYSICS", "icon": Icons.auto_awesome},
  ];
  
   void addSchedule(String title, IconData icon) {
    schedules.add({"title": title, "icon": icon});
    notifyListeners();
  }

  List<Map<String, dynamic>> get schedules => _schedules;

  // ✅ FAQ List
  final List<Map<String, String>> _faqs = [
    {
      "question": "Who should join this batch?",
      "answer": "Anyone preparing for the 2025 exams with focus on core subjects."
    },
    {
      "question": "Till when can I have the access of the batch?",
      "answer": "You will have access until the final exam date."
    },
    {
      "question": "Classes will be live or recorded?",
      "answer": "Both! Live classes + recorded versions will be available."
    },
    {
      "question": "Can I get refund after batch purchase?",
      "answer": "No refunds after the batch is purchased."
    },
  ];

  List<Map<String, String>> get faqs => _faqs;
}
