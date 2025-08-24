import 'package:flutter/material.dart';

class MyHistoryScreen extends StatefulWidget {
  const MyHistoryScreen({super.key});

  @override
  State<MyHistoryScreen> createState() => _MyHistoryScreenState();
}

class _MyHistoryScreenState extends State<MyHistoryScreen> {
  bool isVideosSelected = true;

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
          "Recently Learning",
          style: TextStyle(
              color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),

          // ✅ Toggle between Videos / Documents
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                _tabButton("Videos", isVideosSelected, () {
                  setState(() => isVideosSelected = true);
                }),
                _tabButton("Practice", !isVideosSelected, () {
                  setState(() => isVideosSelected = false);
                }),
              ],
            ),
          ),

          const SizedBox(height: 40),

          // ✅ Show page depending on selected tab
          Expanded(
            child: Center(
              child: isVideosSelected
                  ? _emptyState(
                      title: "No Learning History Yet :(",
                      message: "Explore our batches and start learning!",
                      iconUrl:
                          "https://cdn-icons-png.flaticon.com/512/337/337946.png", // 🎥 video icon
                      buttonText: "Explore Batches",
                    )
                  : _emptyState(
                      title: "No Learning History Yet :(",
                      message: "Explore our batches and start learning!",
                      iconUrl:
                          "https://cdn-icons-png.flaticon.com/512/337/337946.png", // 📄 document icon
                      buttonText: "Explore Batches",
                    ),
            ),
          ),
        ],
      ),
    );
  }

  // ✅ Reusable Empty State Widget
  Widget _emptyState({
    required String title,
    required String message,
    required String iconUrl,
    required String buttonText,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.network(
            iconUrl,
            height: 60,
            color: Colors.black54,
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            message,
            style: const TextStyle(color: Colors.black54, fontSize: 13),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
            ),
            onPressed: () {
              Navigator.pop(context);
              // Navigate to proper screen
            },
            child: Text(
              buttonText,
              style: const TextStyle(color: Colors.white),
            ),
          )
        ],
      ),
    );
  }
  // ✅ Toggle Button
  Widget _tabButton(String text, bool isSelected, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? Colors.teal.shade50 : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: isSelected ? Colors.teal : Colors.grey,
            ),
          ),
        ),
      ),
    );
  }
}
