import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:students_learndeck/Provider/ExploreProvider.dart';
import 'package:students_learndeck/Screens/DashboardScreens/Explorepages/Announcement/announcement.dart';
import 'package:students_learndeck/Screens/DashboardScreens/Explorepages/Descriptionscreens/descriptionscreen.dart';
import 'package:students_learndeck/Screens/DashboardScreens/Explorepages/Pearlscreens/pearlscreen.dart';
import 'package:students_learndeck/Screens/DashboardScreens/Explorepages/TestSeries/testseries.dart';
import 'package:students_learndeck/Screens/DashboardScreens/Explorepages/allclassespages/allclassestab.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ExploreProvider>(
      builder: (context, provider, child) {
        return DefaultTabController(
          length: 5,
          initialIndex: provider.currentTabIndex,
          child: Scaffold(
            backgroundColor: Colors.white,

            // ✅ AppBar
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () => Navigator.pop(context),
              ),
              title: const Text(
                "KTET 3 PHYSICAL SCIENCE [RECORDED + LIVE]",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              centerTitle: true,
              actions: [
                IconButton(
                  icon: const Icon(Icons.share, color: Colors.black),
                  onPressed: () {
                    // TODO: Add share logic
                  },
                ),
              ],
              bottom: TabBar(
                onTap: (index) => provider.changeTab(index), // ✅ provider call
                labelColor: Colors.teal,
                unselectedLabelColor: Colors.black,
                indicatorColor: Colors.teal,
                isScrollable: true,
                labelStyle: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 12),
                unselectedLabelStyle:
                    const TextStyle(fontWeight: FontWeight.normal),
                tabs: const [
                  Tab(text: "Description"),
                  Tab(text: "All classes"),
                  Tab(text: "Pearl"),
                  Tab(text: "Test series"),
                  Tab(text: "Announcement"),
                ],
              ),
            ),

            // ✅ TabBarView
            body: Column(
              children: [
                Expanded(
                  child: TabBarView(
                    children: const [
                      DescriptionTab(),
                      AllClassesTab(),
                      PearlTab(),
                      TestSeriesTab(),
                      AnnouncementTab(),
                    ],
                  ),
                ),

                // ✅ Footer
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 12),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(0, -2)),
                    ],
                  ),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "₹ 3200",
                            style: TextStyle(
                              color: Colors.teal,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.green.shade100,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              "28% OFF",
                              style: TextStyle(
                                color: Colors.green,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 32, vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {},
                        child: const Text(
                          "BUY NOW",
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
