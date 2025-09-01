import 'package:flutter/material.dart';

class Lecture {
  final String title;
  final String time;
  final String date;

  Lecture({required this.title, required this.time, required this.date});
}

class Chapter {
  final String title;
  final String number;
  final List<Lecture> lectures;
  final List<String> notes;

  Chapter({
    required this.title,
    required this.number,
    required this.lectures,
    required this.notes,
  });
}

class PearlItem {
  final String subject;
  final String imageUrl;
  final bool purchased;
  final List<Chapter> chapters;

  PearlItem({
    required this.subject,
    required this.imageUrl,
    this.purchased = false,
    required this.chapters,
  });
}

class PearlProvider extends ChangeNotifier {
  final List<PearlItem> _pearls = [
    PearlItem(
      subject: "ENGLISH",
      imageUrl: "assets/english.jpg",
      purchased: true,
      chapters: [
        Chapter(
          title: "MODERN GRAMMAR AND USAGE",
          number: "1",
          lectures: [
            Lecture(title: "TENSE 01", time: "00:14:08", date: "15 Apr 2025"),
            Lecture(title: "TENSE 02", time: "00:42:25", date: "27 Feb 2025"),
            Lecture(title: "TENSE 03", time: "00:47:35", date: "27 Feb 2025"),
          ],
          notes: ["TENSE 01", "TENSE 02", "TENSE 03", "TENSE 04."],
        ),
        Chapter(
          title: "VOCABULARY",
          number: "2",
          lectures: [
            Lecture(title: "VOCAB 01", time: "00:20:12", date: "10 Jan 2025"),
            Lecture(title: "VOCAB 02", time: "00:32:45", date: "12 Jan 2025"),
          ],
          notes: ["VOCAB NOTES 1", "VOCAB NOTES 2"],
        ),
      ],
    ),
    PearlItem(
      subject: "MALAYALAM",
      imageUrl: "assets/malayalam.jpg",
      purchased: false,
      chapters: [
        Chapter(
          title: "PROSE",
          number: "1",
          lectures: [
            Lecture(title: "PROSE 01", time: "00:25:12", date: "01 Mar 2025"),
          ],
          notes: ["PROSE NOTES 1"],
        ),
      ],
    ),
  ];

  List<PearlItem> get pearls => _pearls;

  PearlItem? _selectedPearl;
  Chapter? _selectedChapter;

  PearlItem? get selectedPearl => _selectedPearl;
  Chapter? get selectedChapter => _selectedChapter;

  void selectPearl(PearlItem pearl) {
    _selectedPearl = pearl;
    _selectedChapter = null;
    print("🔹 Selected Pearl = ${pearl.subject}");
    notifyListeners();
  }

  void selectChapter(Chapter chapter) {
    _selectedChapter = chapter;
    print("🔹 Selected Chapter = ${chapter.title}");
    notifyListeners();
  }

  void togglePurchase(int index) {
    _pearls[index] = PearlItem(
      subject: _pearls[index].subject,
      imageUrl: _pearls[index].imageUrl,
      purchased: !_pearls[index].purchased,
      chapters: _pearls[index].chapters,
    );
    notifyListeners();
  }
}
