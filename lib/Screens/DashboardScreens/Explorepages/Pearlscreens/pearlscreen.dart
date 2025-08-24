import 'package:flutter/material.dart';
import 'package:students_learndeck/Screens/DashboardScreens/Explorepages/Pearlscreens/subjectwise.dart';

class PearlTab extends StatelessWidget {
  const PearlTab({super.key});

  static Widget _pearlCard(context,String subject, String imageUrl) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => const SubjectScreen()),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
                color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
          ],
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(12)),
                  child:Image.asset(
                    imageUrl,
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  )
                  //  Image.network(imageUrl,
                  //     height: 150, width: double.infinity, fit: BoxFit.cover),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(subject,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                            Text(subject,
                                style: const TextStyle(color: Colors.black54)),
                          ]),
                      const Icon(Icons.arrow_forward, color: Colors.teal),
                    ],
                  ),
                ),
              ],
            ),
      
            // ✅ Purchased Badge
            Positioned(
              right: 12,
              top: 12,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  "Purchased",
                  style: TextStyle(
                      color: Colors.green,
                      fontSize: 12,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text("ENGLISH",
            style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        _pearlCard(context,"ENGLISH", "assets/english.jpg"),

        const SizedBox(height: 20),
        const Text("MALAYALAM",
            style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        _pearlCard(context,"MALAYALAM", "assets/malayalam.jpg"),
      ],
    );
  }
}
