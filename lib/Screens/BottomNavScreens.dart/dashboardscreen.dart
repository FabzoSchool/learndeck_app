import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:students_learndeck/Screens/DashboardScreens/explorescreen.dart';
import 'package:students_learndeck/Screens/DashboardScreens/purchasescreen.dart'; 

class DashboardScreen extends StatefulWidget {
  final VoidCallback? onNavigateToStudy; 

  const DashboardScreen({super.key, this.onNavigateToStudy});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String selectedMode = "Online"; // track Online/Offline selection

  bool attempted = false;
bool nonAttempted = false;
bool resume = false;

String selectedTab = ""; // which menu item is selected
bool statusOngoing = false;
bool studyOnline = false;
bool fullYear = false;

void _openFilterSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setSheetState) {
          Widget buildRightContent() {
            switch (selectedTab) {
              case "Status":
                return CheckboxListTile(
                  title: const Text("Ongoing"),
                  value: statusOngoing,
                  onChanged: (val) =>
                      setSheetState(() => statusOngoing = val ?? false),
                );
              case "Study Mode":
                return CheckboxListTile(
                  title: const Text("Online"),
                  value: studyOnline,
                  onChanged: (val) =>
                      setSheetState(() => studyOnline = val ?? false),
                );
              case "Batch Duration":
                return CheckboxListTile(
                  title: const Text("Full Year Course"),
                  value: fullYear,
                  onChanged: (val) =>
                      setSheetState(() => fullYear = val ?? false),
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
                // ✅ Left blue tab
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
                          onTap: () => setSheetState(() => selectedTab = "Status"),
                          selected: selectedTab == "Status",
                        ),
                        ListTile(
                          title: const Text("Study Mode"),
                          onTap: () =>
                              setSheetState(() => selectedTab = "Study Mode"),
                          selected: selectedTab == "Study Mode",
                        ),
                        ListTile(
                          title: const Text("Batch Duration"),
                          onTap: () => setSheetState(() => selectedTab = "Batch Duration"),
                          selected: selectedTab == "Batch Duration",
                        ),
                      ],
                    ),
                  ),
                ),

                // ✅ Right filters content
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header Row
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

                        // ✅ Dynamic right-side content
                        Expanded(child: buildRightContent()),

                        // ✅ Bottom buttons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextButton(
                              onPressed: () {
                                setSheetState(() {
                                  selectedTab = "";
                                  statusOngoing = false;
                                  studyOnline = false;
                                  fullYear = false;
                                });
                              },
                              child: const Text("Clear All"),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                // Apply filter logic here
                                Navigator.pop(context);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor:  Colors.teal,
                                // shape: RoundedRectangleBorder(
                                //   borderRadius: BorderRadius.circular(8),
                                // ),
                              ),
                              child: const Text("Apply Filter",style: TextStyle(color: Colors.white,fontSize: 12),),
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
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 Search + Study Button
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

                // ✅ Study button → Navigate to StudyPage tab
                ElevatedButton(
                  onPressed: () {
                    if (widget.onNavigateToStudy != null) {
                      widget.onNavigateToStudy!(); // switch tab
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

            // 🔹 Filter + Online/Offline
            Row(
              children: [
                // Filter with icon
                GestureDetector(
                  onTap: () => _openFilterSheet(context),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Row(
                      children: const [
                        Icon(Icons.filter_list, size: 16, color: Colors.black54),
                        SizedBox(width: 5),
                        Text("Filter", style: TextStyle(color: Colors.black)),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 10),
                Container(height: 20, width: 1, color: Colors.grey.shade400),
                const SizedBox(width: 10),

                // Online chip
                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedMode = "Online";
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: selectedMode == "Online"
                          ? Colors.teal
                          : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "Online",
                      style: TextStyle(
                        color: selectedMode == "Online"
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                // Offline chip
                GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedMode = "Offline";
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: selectedMode == "Offline"
                          ? Colors.teal
                          : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "Offline",
                      style: TextStyle(
                        color: selectedMode == "Offline"
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 🔹 Conditional content
            if (selectedMode == "Online") ...[
              const Text(
                "Recommended (6)",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              const RecordedList(),
              const RecordedList(),
              const RecordedList(),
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
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      "We couldn't find any matches for KTET",
                      style: TextStyle(fontSize: 14, color: Colors.black),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      "Please try searching with another item",
                      style: TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                  ],
                ),
              )
            ],
          ],
        ),
      ),
    );
  }
}

class RecordedList extends StatelessWidget {
  const RecordedList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
         Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => const ExploreScreen()),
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
                    onPressed: () {
                      // ✅ native share popup
                      Share.share(
                        "Check out this KTET 3 PHYSICAL SCIENCE batch! 📚🔥",
                        subject: "KTET Batch",
                      );
                    },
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
              fontSize: 13,
              fontWeight: FontWeight.bold,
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
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black)),
          SizedBox(width: 16),
          Icon(Icons.calendar_month, size: 14, color: Colors.grey),
          SizedBox(width: 4),
          Text("Ends on ", style: TextStyle(fontSize: 12, color: Colors.black)),
          Text("15 Oct 2025",
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black)),
        ],
      ),
      
      const SizedBox(height: 6),
      
      // Recorded lectures info
      Row(
        children: const [
          Icon(Icons.play_circle_outline, size: 14, color: Colors.grey),
          SizedBox(width: 4),
          Text(
            "Recorded Lectures | Live Lectures | Validity Till Exam",
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
      
      const SizedBox(height: 12),
      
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
          ),
    );
  }
}



// class CustomDrawer extends StatelessWidget {
//   const CustomDrawer({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: SafeArea(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Profile Header
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(16),
//               decoration: const BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [Colors.blue, Colors.purple],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//               ),
//               child: Row(
//                 children: [
//                   const CircleAvatar(
//                     radius: 30,
//                     backgroundImage: NetworkImage(
//                       "https://cdn-icons-png.flaticon.com/512/3135/3135715.png", // profile image
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: const [
//                       Text(
//                         "FathimaSana Sana",
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 16,
//                         ),
//                       ),
//                       SizedBox(height: 4),
//                       Text(
//                         "fathimasana123@gmail.com",
//                         style: TextStyle(
//                           color: Colors.white70,
//                           fontSize: 13,
//                         ),
//                       ),
//                     ],
//                   )
//                 ],
//               ),
//             ),

//             const SizedBox(height: 10),

//             // Menu Items
//             Expanded(
//               child: ListView(
//                 children: [
//                   ListTile(
//                     leading: const Icon(Icons.flag_outlined),
//                     title: const Text("KTET"),
//                     subtitle: const Text("Change your goal"),
//                     onTap: () {},
//                   ),
//                   const Divider(),
//                   ListTile(
//                     leading: const Icon(Icons.article),
//                     title: const Text("Test Series"),
//                     onTap: () {},
//                   ),
//                   ListTile(
//                     leading: const Icon(Icons.info_outline),
//                     title: const Text("About Us"),
//                     onTap: () {},
//                   ),
//                   ListTile(
//                     leading: const Icon(Icons.contact_mail_outlined),
//                     title: const Text("Contact Us"),
//                     onTap: () {},
//                   ),
//                   ListTile(
//                     leading: const Icon(Icons.store),
//                     title: const Text("Xylem Store"),
//                     onTap: () {},
//                   ),
//                   ListTile(
//                     leading: const Icon(Icons.menu_book_outlined),
//                     title: const Text("Library"),
//                     onTap: () {},
//                   ),
//                   ListTile(
//                     leading: const Icon(Icons.rule),
//                     title: const Text("Terms & Conditions"),
//                     onTap: () {},
//                   ),
//                   ListTile(
//                     leading: const Icon(Icons.download),
//                     title: const Text("My Downloads"),
//                     onTap: () {},
//                   ),
//                 ],
//               ),
//             ),

//             const Divider(),

//             // Logout & Version
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: const [
//                   Text(
//                     "Logout",
//                     style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
//                   ),
//                   SizedBox(height: 6),
//                   Text(
//                     "App Version 6.0 (8)",
//                     style: TextStyle(color: Colors.grey, fontSize: 12),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }