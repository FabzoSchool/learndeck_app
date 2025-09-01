import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:students_learndeck/Provider/AnnouncementPovider.dart';


class AnnouncementTab extends StatelessWidget {
  const AnnouncementTab({super.key});

  Widget _announcementCard(String title, String time, String link) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              CircleAvatar(
                radius: 12,
                backgroundColor: Colors.black,
                child: Icon(Icons.person, size: 14, color: Colors.white),
              ),
              SizedBox(width: 6),
              Text("LearnDeck - Team",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Spacer(),
              Text("LearnDeck",
                  style: TextStyle(
                      color: Colors.teal, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 4),
          Text(time,
              style: const TextStyle(color: Colors.black54, fontSize: 12)),
          const SizedBox(height: 8),
          Text(title,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          const SizedBox(height: 6),
          Text(link, style: const TextStyle(color: Colors.blue)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AnnouncementProvider>(
      builder: (context, provider, child) {
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: provider.announcements.length,
          itemBuilder: (context, index) {
            final item = provider.announcements[index];
            return _announcementCard(
              item["title"]!,
              item["time"]!,
              item["link"]!,
            );
          },
        );
      },
    );
  }
}
