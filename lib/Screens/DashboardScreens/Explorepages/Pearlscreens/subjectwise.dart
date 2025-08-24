import 'package:flutter/material.dart';
import 'package:students_learndeck/Screens/DashboardScreens/Explorepages/Pearlscreens/chapterwise.dart';

class SubjectScreen extends StatelessWidget {
  const SubjectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "ENGLISH",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontSize: 16,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Subject Image + Title
            Row(
              children: [
                // Container(
                //   height: 80,
                //   width: 80,
                //   decoration: BoxDecoration(
                //     borderRadius: BorderRadius.circular(8),
                //     image: const DecorationImage(
                //       image: NetworkImage(
                //           "https://via.placeholder.com/150/000000/FFFFFF/?text=ENGLISH"),
                //       fit: BoxFit.cover,
                //     ),
                //   ),
                // ),
                const SizedBox(width: 12),
                const Text(
                  "ENGLISH",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                )
              ],
            ),

            const SizedBox(height: 20),

            // List of Cards
            Expanded(
              child: ListView(
                children: [
                  _chapterCard(context,"MODERN GRAMMAR AND USAGE", "1"),
                  _chapterCard(context,"VOCABULARY", "2"),
                  _chapterCard(context,"READING COMPREHENSION", "3"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ✅ Chapter Card Widget
  Widget _chapterCard(context,String title, String number) {
    return GestureDetector(
      onTap: () {
        // Navigate to chapter details
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChapterwiseScreen()
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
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
            // Vertical Line
            Container(
              width: 6,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.teal,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  bottomLeft: Radius.circular(12),
                ),
              ),
            ),
      
            // Title + Number
            Expanded(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      number,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
