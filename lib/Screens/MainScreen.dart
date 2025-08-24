import 'package:flutter/material.dart';
import 'package:students_learndeck/Screens/BottomNavScreens.dart/dashboardscreen.dart';
import 'package:students_learndeck/Screens/BottomNavScreens.dart/storescreen.dart';
import 'package:students_learndeck/Screens/BottomNavScreens.dart/studypagescreen.dart';
import 'package:students_learndeck/Screens/Drawerpages/aboutus.dart';
import 'package:students_learndeck/Screens/StudyPageScreens/mydownloadsscreen.dart';


class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // ✅ Open with Batches (Dashboard) by default
  int _selectedIndex = 1;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      StudyPageScreen(
        onNavigateToDashboard: () {
          setState(() {
            _selectedIndex = 1; // ✅ Go to Dashboard tab
          });
        },
      ),
      DashboardScreen(
        onNavigateToStudy: () {
          setState(() {
            _selectedIndex = 0; // ✅ Go to Study tab
          });
        },
      ),
      const StoreScreen(),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ✅ Common AppBar with KTET + down arrow
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
        title: Row(
          children: const [
            Text(
              "KTET",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            Icon(Icons.keyboard_arrow_down, color: Colors.black, size: 20),
          ],
        ),
      ),

      // ✅ Custom Drawer
      drawer: _buildDrawer(context),

      // ✅ Body (changes with bottom navigation)
      body: _pages[_selectedIndex],

      // ✅ Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.menu_book), label: "Study Page"),
          BottomNavigationBarItem(
              icon: Icon(Icons.class_), label: "Batches"),
          BottomNavigationBarItem(
              icon: Icon(Icons.store), label: "Store"),
        ],
      ),
    );
  }

  Drawer _buildDrawer(BuildContext context) {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.66, // ~2/3 screen
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ✅ Curved gradient header
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.teal, Colors.blue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(40),
              ),
            ),
            padding: const EdgeInsets.symmetric(vertical: 35, horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: NetworkImage(
                      "https://cdn-icons-png.flaticon.com/512/3135/3135715.png"),
                ),
                SizedBox(height: 12),
                Text(
                  "Fathima Sana",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "Sana@gmail.com",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // ✅ Menu Items with Divider
          _drawerItem(Icons.school, "KTET", subText: "Change your goal"),
          const Divider(height: 1),

          _drawerItem(Icons.info_outline, "About Us",onTap: (){
             Navigator.push(context, MaterialPageRoute(builder: (context) => AboutScreen()));
          }),
          const Divider(height: 1),

          _drawerItem(Icons.phone, "Contact Us"),
          const Divider(height: 1),

         

          _drawerItem(Icons.library_books, "Library"),
          const Divider(height: 1),

          _drawerItem(Icons.rule, "Terms & Conditions"),
          const Divider(height: 1),

          _drawerItem(Icons.download, "My Downloads",onTap: (){
             Navigator.push(context, MaterialPageRoute(builder: (context) => MyDownloadScreen()));
          }),
          const Divider(height: 1),

          const Spacer(),

          // ✅ Logout
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red, size: 20),
            title: const Text(
              "Logout",
              style: TextStyle(color: Colors.red, fontSize: 14),
            ),
            onTap: () {},
          ),

          const Padding(
            padding: EdgeInsets.all(12.0),
            child: Text(
              "App Version 6.0 (8)",
              style: TextStyle(fontSize: 12, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  // ✅ Reusable Drawer Item
Widget _drawerItem(IconData icon, String title, {String? subText, VoidCallback? onTap}) {
  return ListTile(
    dense: true,
    minLeadingWidth: 28,
    leading: Icon(icon, size: 20, color: Colors.black87),
    title: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        if (subText != null)
          Text(
            subText,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
      ],
    ),
    trailing: title == "KTET"
        ? const Icon(Icons.chevron_right, size: 20, color: Colors.black54)
        : null,
    onTap: onTap, // ✅ Pass callback
  );
 }
}
