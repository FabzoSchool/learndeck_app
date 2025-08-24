import 'package:flutter/material.dart';

class ScheduleCard extends StatelessWidget {
  final String title;
  final IconData icon;

  const ScheduleCard({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.teal),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
         CircleAvatar(
              radius: 20,
              backgroundColor: Colors.blue.withOpacity(0.15),
              child: Icon(icon, color: Colors.blue, size: 22),
            ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

/// -------------------------
/// SCHEDULE LIST SCREEN
/// -------------------------
class ScheduleListScreen extends StatelessWidget {
  const ScheduleListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final schedules = [
      {"title": "NOTICE", "icon": Icons.notifications},
      {"title": "ENGLISH", "icon": Icons.menu_book},
      {"title": "MALAYALAM", "icon": Icons.language},
      {"title": "PSYCHOLOGY & PEDAGOGY", "icon": Icons.psychology},
      {"title": "CHEMISTRY", "icon": Icons.science},
      {"title": "PHYSICS", "icon": Icons.auto_awesome},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Your Schedule")),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.9,
          ),
          itemCount: schedules.length,
          itemBuilder: (context, index) {
            final schedule = schedules[index];
            return ScheduleCard(
              title: schedule["title"] as String,
              icon: schedule["icon"] as IconData,
            );
          },
        ),
      ),
    );
  }
}
