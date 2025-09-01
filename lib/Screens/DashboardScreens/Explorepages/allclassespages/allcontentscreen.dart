import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:students_learndeck/Provider/AllClassesProvider.dart';

class AllContentScreen extends StatelessWidget {
  const AllContentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AllClassesProvider>(builder: (context, provider, child) {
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
                    _tabButton(context, "Lectures", 0),
                    _tabButton(context, "Notes", 1),
                    _tabButton(context, "DPPs", 2),
                    _tabButton(context, "DPP PDFs", 3),
                    _tabButton(context, "DPP Videos", 4),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ✅ Content Area
            Expanded(
              child: _getTabContent(context),
            ),
          ],
        ),
      );
    });
  }

  // ✅ Reusable Tab Button
  Widget _tabButton(BuildContext context, String text, int index) {
    return Consumer<AllClassesProvider>(builder: (context, provider, child) {
      final bool isSelected = provider.selectedTab == index;
      return GestureDetector(
        onTap: () => provider.changeTab(index),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 6),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: isSelected ? Colors.teal : Colors.black,
            ),
          ),
        ),
      );
    });
  }

  // ✅ Content based on selected tab
  Widget _getTabContent(BuildContext context) {
    return Consumer<AllClassesProvider>(builder: (context, provider, child) {
      switch (provider.selectedTab) {
        case 0: // Lectures
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: provider.lectures.length,
            itemBuilder: (context, index) {
              final lecture = provider.lectures[index];
              return _lectureCard(context, lecture["title"]!,
                  lecture["date"]!, lecture["duration"]!);
            },
          );

        case 1: // Notes
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: provider.notes.length,
            itemBuilder: (context, index) {
              return _noteCard(context, provider.notes[index]);
            },
          );

        case 2: // DPPs
          return _emptyState("DPPs");

        case 3: // DPP PDFs
          return _emptyState("DPP PDFs");

        case 4: // DPP Videos
          return _dppVideoInstructions();

        default:
          return const Center(child: Text("No Content"));
      }
    });
  }

  // ✅ Lecture Card
  Widget _lectureCard(
      BuildContext context, String title, String date, String duration) {
    return GestureDetector(
      onTap: () => context.read<AllClassesProvider>().showPurchaseDialog(context),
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
                offset: const Offset(0, 3)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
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
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.calendar_today,
                              size: 14, color: Colors.black54),
                          const SizedBox(width: 4),
                          Text(date,
                              style: const TextStyle(
                                  fontSize: 13, color: Colors.black54)),
                          const SizedBox(width: 16),
                          const Icon(Icons.access_time,
                              size: 14, color: Colors.black54),
                          const SizedBox(width: 4),
                          Text(duration,
                              style: const TextStyle(
                                  fontSize: 13, color: Colors.black54)),
                          const Spacer(),
                          const Icon(Icons.lock,
                              size: 18, color: Colors.black54),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.teal),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text("Mark as Complete",
                    style: TextStyle(color: Colors.teal)),
              ),
            )
          ],
        ),
      ),
    );
  }

  // ✅ Note Card
  Widget _noteCard(BuildContext context, String title) {
    return GestureDetector(
      onTap: () => context.read<AllClassesProvider>().showPurchaseDialog(context),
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
                offset: const Offset(0, 3)),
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
              child:
                  const Icon(Icons.description, color: Colors.blue, size: 26),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(title,
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w600)),
            ),
            const Icon(Icons.lock, color: Colors.black54, size: 20),
          ],
        ),
      ),
    );
  }

  // ✅ Empty State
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
            Text("No $label Found!",
                style:
                    const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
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
