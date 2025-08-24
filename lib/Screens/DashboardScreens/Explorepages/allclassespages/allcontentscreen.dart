import 'package:flutter/material.dart';

class AllContentScreen extends StatefulWidget {
  const AllContentScreen({super.key});

  @override
  State<AllContentScreen> createState() => _AllContentScreenState();
}

class _AllContentScreenState extends State<AllContentScreen> {
  int selectedTab = 0;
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
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),

          // ✅ Scrollable TabBar Pills
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _tabButton("Lectures", 0),
                  _tabButton("Notes", 1),
                  _tabButton("DPPs", 2),
                  _tabButton("DPP PDFs", 3),
                  _tabButton("DPP Videos", 4),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // ✅ Content Area
          Expanded(
            child: _getTabContent(),
          ),
        ],
      ),
    );
  }

  // ✅ Reusable Tab Button
  Widget _tabButton(String text, int index) {
    final bool isSelected = selectedTab == index;
    return GestureDetector(
      onTap: () {
        setState(() => selectedTab = index);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          text,
          maxLines: 1, // ✅ keep in one line
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: isSelected ? Colors.teal : Colors.black,
          ),
        ),
      ),
    );
  }

  // ✅ Content based on selected tab
  Widget _getTabContent() {
    switch (selectedTab) {
      case 0:
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _lectureCard(),
          ],
        );

      case 1:
        // ✅ Notes tab updated to match screenshot design
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _noteCard("INTRODUCTION"),
            _noteCard("Chapter 1 - Basics"),
            _noteCard("Chapter 2 - Advanced"),
          ],
        );

      case 2:
        return _emptyState("DPPs");

      case 3:
        return _emptyState("DPP PDFs");

      case 4:
        return _dppVideoInstructions();

      default:
        return const Center(child: Text("No Content"));
    }
  }

  // ✅ Lecture Card
  Widget _lectureCard() {
    return GestureDetector(
      onTap:  () => _showPurchaseDialog(context),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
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
                // Icon / Thumbnail
                Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.park, color: Colors.green, size: 32),
                ),
                const SizedBox(width: 12),
      
                // Title & Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "INTRODUCTION",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: const [
                          Icon(Icons.calendar_today,
                              size: 14, color: Colors.black54),
                          SizedBox(width: 4),
                          Text(
                            "23 Apr 2025",
                            style: TextStyle(
                                fontSize: 13, color: Colors.black54),
                          ),
                          SizedBox(width: 16),
                          Icon(Icons.access_time,
                              size: 14, color: Colors.black54),
                          SizedBox(width: 4),
                          Text(
                            "00:37:20",
                            style: TextStyle(
                                fontSize: 13, color: Colors.black54),
                          ),
                          Spacer(),
                          Icon(Icons.lock, size: 18, color: Colors.black54),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
      
            // Button
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.teal),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "Mark as Complete",
                  style: TextStyle(color: Colors.teal),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  // ✅ Note Card (from screenshot design)
  Widget _noteCard(String title) {
    return GestureDetector(
      onTap:  () => _showPurchaseDialog(context),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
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
            Container(
              height: 45,
              width: 45,
              decoration: BoxDecoration(
                color: Colors.blue.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.description, color: Colors.blue, size: 26),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const Icon(Icons.lock, color: Colors.black54, size: 20),
          ],
        ),
      ),
    );
  }

  // ✅ Empty State for DPPs/PDFs
  Widget _emptyState(String label) {
    return Center(
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.network(
              "https://cdn-icons-png.flaticon.com/512/4076/4076549.png",
              height: 60,
            ),
            const SizedBox(height: 16),
            Text(
              "No $label Found!",
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  // ✅ DPP Video Instructions
  Widget _dppVideoInstructions() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Hello Bacche,", style: TextStyle(fontSize: 15)),
          const SizedBox(height: 12),
          const Text(
            "You can follow the below steps to view the solutions of DPPs Questions :",
            style: TextStyle(fontSize: 14),
          ),
          const SizedBox(height: 12),
          const Text(
            "1. Go to the “DPPs” section.\n"
            "2. Select the DPP that you want to attempt.\n"
            "3. Attempt any question of the selected DPP and Submit your answer.\n"
            "4. Once you submit the answer of any question, you can view its Video Solution after clicking on the “Show Solution” button on the screen",
            style: TextStyle(fontSize: 14, height: 1.5),
          ),
          const SizedBox(height: 20),
          Center(
            child: Image.network(
              "https://cdni.iconscout.com/illustration/premium/thumb/student-learning-illustration-download-in-svg-png-gif-file-formats--young-people-study-online-school-pack-illustrations-3866137.png",
              height: 160,
            ),
          ),
        ],
      ),
    );
  }
}
