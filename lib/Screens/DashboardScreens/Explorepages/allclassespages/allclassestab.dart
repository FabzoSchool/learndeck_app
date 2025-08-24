import 'package:flutter/material.dart';
import 'package:students_learndeck/Screens/DashboardScreens/Explorepages/allclassespages/allclasses.dart';

class AllClassesTab extends StatelessWidget {
  const AllClassesTab({super.key,});

  static Widget _subjectCard(context,
      String title, String chapter, String imageUrl,) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) =>  AllClassesScreen()),
        );
      },
      child: Container(
        width: 150,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.teal.shade100),
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                imageUrl,
                height: 80,
                width: double.infinity,
                fit: BoxFit.cover,
              )
              // Image.network(imageUrl,
              //     height: 80, width: double.infinity, fit: BoxFit.cover),
            ),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(chapter,
                style: const TextStyle(color: Colors.black54, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  // ✅ Updated Infinite Practice container (as per screenshot)
  Widget _infinitePracticeCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.teal, width: 1.2),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: Colors.teal.shade50,
            child: const Icon(Icons.edit, size: 20, color: Colors.teal),
          ),
          const SizedBox(width: 12),
          const Text("Infinite Practice",
              style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.black)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "All Subjects",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Subjects Grid
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _subjectCard(context,
                  "NOTICE", "1 Chapter", "assets/chapter.png"),
              _subjectCard(context,
                  "MALAYALAM", "1 Chapter", "assets/malayalam.jpg"),
              _subjectCard(context,
                  "CHEMISTRY", "3 Chapter", "assets/chemistry.jpg"),
              _subjectCard(context,
                  "ENGLISH", "1 Chapter", "assets/english.jpg"),
              _subjectCard(context,"PSYCHOLOGY & PEDAGOGY", "4 Chapter",
                  "assets/psychology.jpg"),
              _subjectCard(context,
                  "PHYSICS", "0 Chapter", "assets/physics.jpg"),
            ],
          ),

          const SizedBox(height: 24),

          // Infinite Learning Section
          const Text("Infinite Learning",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          _infinitePracticeCard(),
        ],
      ),
    );
  }
}
