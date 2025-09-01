import 'package:flutter/material.dart';

class DashBoardProvider extends ChangeNotifier {
  String selectedMode = "Online";
  String selectedTab = "";
  bool statusOngoing = false;
  bool studyOnline = false;
  bool fullYear = false;

  // 🔹 Full batch list (with all details needed for your original RecordedList design)
  final List<Map<String, dynamic>> recordedBatches = [
    {
      "title": "KTET 3 PHYSICAL SCIENCE [RECORDED + LIVE]",
      "subject": "Malayalam",
      "subtitle": "Targeted Batch for Kerala PSC Aspirants",
      "startDate": "15 Apr 2025",
      "endDate": "15 Oct 2025",
      "price": "₹ 3200",
      "discount": "Discount of 28% applied",
      "image":
          "https://img.freepik.com/free-photo/teacher-explaining-lesson-online-class_23-2149041575.jpg",
      "isNew": true,
      "extraInfo": "Recorded Lectures | Live Lectures | Validity Till Exam"
    },
    {
      "title": "KTET 2 ENGLISH SPECIAL BATCH",
      "subject": "English",
      "subtitle": "Complete English Teaching Methodology Batch",
      "startDate": "20 May 2025",
      "endDate": "20 Nov 2025",
      "price": "₹ 2800",
      "discount": "Discount of 20% applied",
      "image":
          "https://img.freepik.com/free-photo/medium-shot-kid-learning-online_23-2149301324.jpg",
      "isNew": false,
      "extraInfo": "Recorded + Live | Validity Till Exam"
    },
  ];

  // 🔹 Same filter methods
  void changeMode(String mode) {
    selectedMode = mode;
    notifyListeners();
  }

  void changeTab(String tab) {
    selectedTab = tab;
    notifyListeners();
  }

  void toggleStatusOngoing(bool value) {
    statusOngoing = value;
    notifyListeners();
  }

  void toggleStudyOnline(bool value) {
    studyOnline = value;
    notifyListeners();
  }

  void toggleFullYear(bool value) {
    fullYear = value;
    notifyListeners();
  }

  void clearFilters() {
    selectedTab = "";
    statusOngoing = false;
    studyOnline = false;
    fullYear = false;
    notifyListeners();
  }
}
