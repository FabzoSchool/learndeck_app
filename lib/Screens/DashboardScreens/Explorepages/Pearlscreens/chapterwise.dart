import 'package:flutter/material.dart';

class ChapterwiseScreen extends StatefulWidget {
  const ChapterwiseScreen({super.key});

  @override
  State<ChapterwiseScreen> createState() => _ChapterwiseScreenState();
}

class _ChapterwiseScreenState extends State<ChapterwiseScreen> {
  int selectedTab = 0; // 0 = Lectures, 1 = Notes
   void _showPurchaseDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false, // prevents closing by tapping outside
      builder: (BuildContext context) {
        return AlertDialog(
          content: const Text(
            "Purchase the batch to unlock all the content.",
            style: TextStyle(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // close dialog
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                // Add purchase logic here
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Purchase clicked")),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
              ),
              child: const Text("Purchase",style: TextStyle(color: Colors.white),),
            ),
          ],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "All Content",
          style: TextStyle(
              color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),

          // ✅ Custom TabBar
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                _tabButton("LECTURES", 0),
                _tabButton("NOTES", 1),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // ✅ Tab Content
          Expanded(
            child: selectedTab == 0 ? _lecturesTab() : _notesTab(),
          ),
        ],
      ),
    );
  }

  // ✅ Tab Button
  Widget _tabButton(String text, int index) {
    bool isSelected = selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.teal : Colors.black87,
            ),
          ),
        ),
      ),
    );
  }

  // ✅ Lectures Tab
  Widget _lecturesTab() {
    final lectures = [
      {"title": "TENSE 01", "time": "00:14:08", "date": "15 Apr 2025"},
      {"title": "TENSE 02", "time": "00:42:25", "date": "27 Feb 2025"},
      {"title": "TENSE 03", "time": "00:47:35", "date": "27 Feb 2025"},
      {"title": "TENSE 04.", "time": "00:40:12", "date": "27 Feb 2025"},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: lectures.length,
      itemBuilder: (context, index) {
        final lec = lectures[index];
        return GestureDetector(
      onTap:  () => _showPurchaseDialog(context),
          child: Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    // Icon
                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.green.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.eco,
                          color: Colors.green, size: 30),
                    ),
                    const SizedBox(width: 12),
                    // Title, Time, Date
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            lec["title"]!,
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Text(lec["time"]!,
                                  style: const TextStyle(
                                      color: Colors.black54, fontSize: 13)),
                              const SizedBox(width: 20),
                              Text(lec["date"]!,
                                  style: const TextStyle(
                                      color: Colors.black54, fontSize: 13)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: const [
                    Icon(Icons.check_circle,
                        color: Colors.green, size: 18),
                    SizedBox(width: 6),
                    Text("Mark as Complete",
                        style: TextStyle(
                            fontSize: 13, color: Colors.black87)),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ✅ Notes Tab
  Widget _notesTab() {
    final notes = [
      "TENSE 01",
      "TENSE 02",
      "TENSE 03",
      "TENSE 04.",
      "PREPOSITION",
      "REPORTED SPEECH 01"
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: notes.length,
      itemBuilder: (context, index) {
        return GestureDetector(
      onTap:  () => _showPurchaseDialog(context),
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                // PDF Icon
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: Colors.teal.shade50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.picture_as_pdf,
                      color: Colors.teal, size: 24),
                ),
                const SizedBox(width: 12),
                // Title
                Expanded(
                  child: Text(
                    notes[index],
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                ),
                // Lock Icon
                const Icon(Icons.lock, color: Colors.teal, size: 22),
              ],
            ),
          ),
        );
      },
    );
  }
}
