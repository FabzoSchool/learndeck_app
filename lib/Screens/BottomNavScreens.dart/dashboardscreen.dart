import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:students_learndeck/Provider/DashboardProvider.dart';
import 'package:students_learndeck/Screens/DashboardScreens/explorescreen.dart';
import 'package:students_learndeck/Screens/DashboardScreens/purchasescreen.dart';

class DashboardScreen extends StatelessWidget {
  final VoidCallback? onNavigateToStudy;

  const DashboardScreen({super.key, this.onNavigateToStudy});

  void _openFilterSheet(BuildContext context) {
    final provider = Provider.of<DashBoardProvider>(context, listen: false);
    print("🔍 Selected Mode: ${provider.selectedMode}");

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Consumer<DashBoardProvider>(
          builder: (context, provider, child) {
             print("📢 Current Mode: ${provider.selectedMode}");
            print("📢 Current Tab: ${provider.selectedTab}");
            Widget buildRightContent() {
              switch (provider.selectedTab) {
                case "Status":
                  return CheckboxListTile(
                    title: const Text("Ongoing"),
                    value: provider.statusOngoing,
                    onChanged: (val) =>
                        provider.toggleStatusOngoing(val ?? false),
                  );
                case "Study Mode":
                  return CheckboxListTile(
                    title: const Text("Online"),
                    value: provider.studyOnline,
                    onChanged: (val) =>
                        provider.toggleStudyOnline(val ?? false),
                  );
                case "Batch Duration":
                  return CheckboxListTile(
                    title: const Text("Full Year Course"),
                    value: provider.fullYear,
                    onChanged: (val) =>
                        provider.toggleFullYear(val ?? false),
                  );
                default:
                  return const Center(
                    child: Text(
                      "Select a filter from the left menu",
                      style: TextStyle(color: Colors.black54),
                    ),
                  );
              }
            }

            return Container(
              height: MediaQuery.of(context).size.height * 0.55,
              child: Row(
                children: [
                  // Left menu
                  Container(
                    width: 140,
                    color: Colors.teal.withOpacity(0.1),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(bottom: 12.0),
                            child: Text(
                              "Filters",
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ),
                          ListTile(
                            title: const Text("Status"),
                            onTap: () => provider.changeTab("Status"),
                            selected: provider.selectedTab == "Status",
                          ),
                          ListTile(
                            title: const Text("Study Mode"),
                            onTap: () => provider.changeTab("Study Mode"),
                            selected: provider.selectedTab == "Study Mode",
                          ),
                          ListTile(
                            title: const Text("Batch Duration"),
                            onTap: () =>
                                provider.changeTab("Batch Duration"),
                            selected: provider.selectedTab == "Batch Duration",
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Right content
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "Filters",
                                style: TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              IconButton(
                                icon: const Icon(Icons.close),
                                onPressed: () => Navigator.pop(context),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),

                          Expanded(child: buildRightContent()),

                          // Bottom buttons
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton(
                                onPressed: provider.clearFilters,
                                child: const Text("Clear All"),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.teal,
                                ),
                                child: const Text(
                                  "Apply Filter",
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DashBoardProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          backgroundColor: Colors.grey[100],
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Search + Study
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.search, color: Colors.grey),
                            SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: "Search here...",
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () {
                        if (onNavigateToStudy != null) {
                          onNavigateToStudy!();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        "Study",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                // Filters + Online/Offline
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => _openFilterSheet(context),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.filter_list,
                                size: 16, color: Colors.black54),
                            SizedBox(width: 5),
                            Text("Filter",
                                style: TextStyle(color: Colors.black)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(height: 20, width: 1, color: Colors.grey.shade400),
                    const SizedBox(width: 10),

                    // Online
                    GestureDetector(
                      onTap: () => provider.changeMode("Online"),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          color: provider.selectedMode == "Online"
                              ? Colors.teal
                              : Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          "Online",
                          style: TextStyle(
                            color: provider.selectedMode == "Online"
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),

                    // Offline
                    GestureDetector(
                      onTap: () => provider.changeMode("Offline"),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          color: provider.selectedMode == "Offline"
                              ? Colors.teal
                              : Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          "Offline",
                          style: TextStyle(
                            color: provider.selectedMode == "Offline"
                                ? Colors.white
                                : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Conditional content
                if (provider.selectedMode == "Online") ...[
                    Text(
                      "Recommended (${provider.recordedBatches.length})",
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 15),

                    // Build full RecordedList design from provider
                    Column(
                      children: provider.recordedBatches.map((batch) {
                        return RecordedList(batch: batch);
                      }).toList(),
                    ),
                  ] else ...[
                  const SizedBox(height: 80),
                  Center(
                    child: Column(
                      children: [
                        Image.network(
                          "https://cdn-icons-png.flaticon.com/512/4076/4076549.png",
                          width: 100,
                          height: 100,
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          "Sorry!",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          "We couldn't find any matches for KTET",
                          style:
                              TextStyle(fontSize: 14, color: Colors.black),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          "Please try searching with another item",
                          style:
                              TextStyle(fontSize: 13, color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class RecordedList extends StatelessWidget {
  final Map<String, dynamic> batch;

  const RecordedList({super.key, required this.batch});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ExploreScreen()),
        );
      },
      child: Container(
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
              // 🔹 Title + New + Share
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      batch["title"],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  if (batch["isNew"] == true)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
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
                    onPressed: () {
                      Share.share(
                        "Check out this ${batch["title"]}! 📚🔥",
                        subject: "KTET Batch",
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // 🔹 Image with subject tag
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      batch["image"],
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: 160,
                    ),
                  ),
                  Positioned(
                    bottom: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        batch["subject"],
                        style: const TextStyle(
                            color: Colors.black, fontSize: 12),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // 🔹 Subtitle
              Row(
                children: [
                  const Icon(Icons.person_2_outlined,
                      size: 14, color: Colors.grey),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      batch["subtitle"],
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // 🔹 Dates
              Row(
                children: [
                  const Icon(Icons.calendar_today,
                      size: 14, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text("Starts on ${batch["startDate"]}",
                      style: const TextStyle(
                          fontSize: 12, color: Colors.black)),
                  const SizedBox(width: 16),
                  const Icon(Icons.calendar_month,
                      size: 14, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text("Ends on ${batch["endDate"]}",
                      style: const TextStyle(
                          fontSize: 12, color: Colors.black)),
                ],
              ),
              const SizedBox(height: 6),

              // 🔹 Recorded lectures info
              Row(
                children: [
                  const Icon(Icons.play_circle_outline,
                      size: 14, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(
                    batch["extraInfo"],
                    style:
                        const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // 🔹 Price + Discount
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    batch["price"],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.local_offer,
                            size: 16, color: Colors.green),
                        const SizedBox(width: 6),
                        Text(
                          batch["discount"],
                          style: const TextStyle(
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

              // 🔹 Buttons (Explore + Buy Now)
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
                                builder: (context) =>
                                    const ExploreScreen()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color.fromARGB(255, 196, 219, 216),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding:
                              const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text(
                          "EXPLORE",
                          style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold),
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
                                builder: (context) =>
                                    const PurchaseScreen()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding:
                              const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text(
                          "BUY NOW",
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

