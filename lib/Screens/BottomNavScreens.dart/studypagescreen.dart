import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:students_learndeck/Provider/StudyPageProvider.dart';
import 'package:students_learndeck/Screens/DashboardScreens/explorescreen.dart';
import 'package:students_learndeck/Screens/DashboardScreens/purchasescreen.dart';
import 'package:students_learndeck/Screens/StudyPageScreens/mybatchesscreen.dart';
import 'package:students_learndeck/Screens/StudyPageScreens/mydoubtsscreen.dart';
import 'package:students_learndeck/Screens/StudyPageScreens/mydownloadsscreen.dart';
import 'package:students_learndeck/Screens/StudyPageScreens/myhistoryscreen.dart';

class StudyPageScreen extends StatelessWidget {
  final VoidCallback? onNavigateToDashboard;

  const StudyPageScreen({super.key, this.onNavigateToDashboard});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Quick Access",
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black)),
            const SizedBox(height: 12),

            // ✅ Quick Access Cards
            Row(
              children: [
                Expanded(
                  child: _quickAccessCard("My Batches", Icons.school,
                      Colors.blue, () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const MyBatchesScreen()),
                    );
                  }),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _quickAccessCard(
                      "My History", Icons.history, Colors.orange, () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const MyHistoryScreen()),
                    );
                  }),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _quickAccessCard(
                      "My Doubts", Icons.help_outline, Colors.green, () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const MyDoubtsScreen()),
                    );
                  }),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // ✅ Downloads
            Row(
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width / 3,
                  child: _quickAccessCard(
                      "My Downloads", Icons.download, Colors.purple, () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const MyDownloadScreen()),
                    );
                  }),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ✅ Recommended + Switch with Provider
            Consumer<StudyPageProvider>(
              builder: (context, provider, child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Top Recommended Batches",
                            style: TextStyle(
                                fontSize: 15, fontWeight: FontWeight.bold)),
                        SizedBox(height: 4),
                        Text("Let's start with these popular batches",
                            style: TextStyle(fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                    Column(
                      children: [
                        Switch(
                          value: provider.isOnline,
                          onChanged: (value) =>
                              provider.toggleOnline(value), // ✅ provider call
                          activeColor: Colors.teal,
                        ),
                        Text(provider.isOnline ? "online" : "offline",
                            style: const TextStyle(
                                fontSize: 11, color: Colors.grey))
                      ],
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 10),
            const StudyList(),

            // ✅ View All -> flip tab instead of push
            Container(
              height: 35,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: InkWell(
                onTap: () {
                  if (onNavigateToDashboard != null) {
                    onNavigateToDashboard!();
                  }
                },
                child: const Center(child: Text("View All")),
              ),
            )
          ],
        ),
      ),
    );
  }

  // Card Builder
  Widget _quickAccessCard(
      String title, IconData icon, Color color, void Function()? onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
                color: Colors.black12, blurRadius: 4, offset: const Offset(0, 2))
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: color.withOpacity(0.15),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(height: 8),
            Text(title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Colors.black)),
          ],
        ),
      ),
    );
  }
}



class StudyList extends StatelessWidget {
  const StudyList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
          margin: const EdgeInsets.only(top: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
    color: Colors.black12,
    blurRadius: 4,
    offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
    // Title + New + Share
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Expanded(
          child: Text(
            "KTET 3 PHYSICAL SCIENCE [RECORDED + LIVE]",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.yellow.shade600,
            borderRadius: BorderRadius.circular(6),
          ),
          child: const Text(
            "New",
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.share, size: 20),
          onPressed: () {},
        ),
      ],
    ),
    
    const SizedBox(height: 8),
    
    // Image with Malayalam label inside
    Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            "https://img.freepik.com/free-photo/teacher-explaining-lesson-online-class_23-2149041575.jpg", // example
            fit: BoxFit.cover,
            width: double.infinity,
            height: 160,
          ),
        ),
        Positioned(
          bottom: 8,
          left: 8,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.6),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Text(
              "Malayalam",
              style: TextStyle(color: Colors.black, fontSize: 12),
            ),
          ),
        ),
      ],
    ),
    
    const SizedBox(height: 10),
    
    // Subtitle
     Row(
      children: const [
        Icon(Icons.person_2_outlined, size: 14, color: Colors.grey),
        SizedBox(width: 4),
        Text(
          "Targeted Batch for Kerala PSC Aspirants",
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
      ],
    ),
    
    const SizedBox(height: 8),
    
    // Dates with icons
    Row(
      children: const [
        Icon(Icons.calendar_today, size: 14, color: Colors.grey),
        SizedBox(width: 4),
        Text("Starts on ", style: TextStyle(fontSize: 12, color: Colors.black)),
        Text("15 Apr 2025",
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.black)),
        SizedBox(width: 16),
        Icon(Icons.calendar_month, size: 14, color: Colors.grey),
        SizedBox(width: 4),
        Text("Ends on ", style: TextStyle(fontSize: 12, color: Colors.black)),
        Text("15 Oct 2025",
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.black)),
      ],
    ),
    
    const SizedBox(height: 6),
     Divider(),
        
    // Price + Discount (aligned right)
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "₹ 3200",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.teal,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.green.shade50,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: const [
              Icon(Icons.local_offer, size: 16, color: Colors.green),
              SizedBox(width: 6),
              Text(
                "Discount of 28% applied",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Colors.green,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
    const SizedBox(height: 15),
    
    // Explore + Buy Now buttons
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(left: 6),
            child: ElevatedButton(
              onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const ExploreScreen()),
                    );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 196, 219, 216),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text(
                "EXPLORE",
                style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(left: 6),
            child: ElevatedButton(
              onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const PurchaseScreen()),
                    );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text(
                "BUY NOW",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ],
    ),
              ],
            ),
          ),
        );
  }
}

