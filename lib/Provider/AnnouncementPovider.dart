import 'package:flutter/material.dart';

class AnnouncementProvider with ChangeNotifier {
  final List<Map<String, String>> _announcements = [
    {
      "title": "JOIN TELEGRAM GROUP",
      "time": "Last month",
      "link": "https://t.me/+ercspVTqghpmYmM1",
    },
    {
      "title": "TELEGRAM CHANNEL LINK MAK",
      "time": "3 months ago",
      "link": "https://t.me/PSC_Thriller https://t.me/Jerin9292",
    },
    {
      "title": "KTET 3 physical science",
      "time": "3 months ago",
      "link": "https://t.me/+Q0K6o9ZnhKQwNzY1",
    },
  ];

  List<Map<String, String>> get announcements => _announcements;

  // ✅ Add new announcement dynamically
  void addAnnouncement(String title, String time, String link) {
    _announcements.insert(0, {
      "title": title,
      "time": time,
      "link": link,
    });
    notifyListeners();
  }
}
