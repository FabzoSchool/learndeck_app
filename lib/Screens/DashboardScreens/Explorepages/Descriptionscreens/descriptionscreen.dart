import 'package:flutter/material.dart';
import 'package:students_learndeck/Screens/DashboardScreens/Explorepages/Descriptionscreens/schedule.dart';

class DescriptionTab extends StatelessWidget {
  const DescriptionTab({super.key});
   static void _showTeacherPopup(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                const Text(
                  "Sumi Miss",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(
                        "assets/teachers.png",
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      )
                      // Image.network(
                      //   "https://via.placeholder.com/400x200",
                      //   height: 180,
                      //   width: double.infinity,
                      //   fit: BoxFit.cover,
                      // ),
                      
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const Center(
                  child: Text(
                    "Quotes",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 8),
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 5,
                        )
                      ],
                    ),
                    child: const Text(
                      "Welcome to learndeck",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Center(
                  child: Text(
                    "Introduction",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 5,
                      )
                    ],
                  ),
                  child: const Text(
                    "SUMI P\n\n"
                    "B.Sc., M.Sc., B.Ed., M.A. English, MBA, B.Li.Sc.\n"
                    "Teaching experience 12+ years\n"
                    "Central govt job... Assistant Branch Manager LIC OF INDIA",
                    style: TextStyle(fontSize: 14),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Heading
          const Text(
            "This Batch Includes",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),

          // Scrollable horizontal cards
          SizedBox(
            height: 120,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _infoCard("200+ Hrs", "Recorded Lectures"),
                _infoCard("50+", "Live Lectures"),
                _infoCard("Validity", "Validity Till Exam"),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Duration
          _infoRow(
            "https://img.icons8.com/color/48/calendar--v1.png",
            "Duration:",
            "15 APRIL 2025 - 15 October 2025",
          ),
          const SizedBox(height: 16),

          // Validity
          _infoRow(
            "https://img.icons8.com/color/48/calendar--v1.png",
            "Validity:",
            "Till exam",
            highlight: true,
          ),
          const SizedBox(height: 16),

          // Recordings available
          _infoRow(
            "https://img.icons8.com/color/48/star--v1.png",
            null,
            "Recordings of all lectures will be available",
          ),
          const SizedBox(height: 16),

          // Previous Year Papers
          _infoRow(
            "https://img.icons8.com/color/48/star--v1.png",
            null,
            "Previous Year Question Papers",
          ),
          const SizedBox(height: 16),

          // Subjects
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(
                "https://img.icons8.com/color/48/books.png",
                height: 28,
                width: 28,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: RichText(
                  text: const TextSpan(
                    text: "Subjects:\n",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                    children: [
                      TextSpan(
                        text:
                            "English, Malayalam, Psychology & Pedagogy, Biology, Chemistry, Physics",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
         const SizedBox(height: 24),

          // ✅ Know Your Teachers
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Know Your Teachers",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
               TextButton(
                onPressed: () {
                  Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TeachersListScreen()),
              );
                }, 
                child:  const Text(
                "View All",
                style: TextStyle(color: Colors.blue),
              ),)
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
          height: 250,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _teacherCard(context,"Nisam Sir", "ENGLISH", "1 Yr",
                  "assets/teachers.png"),
              _teacherCard(context,"Faris Sir", "ENGLISH", "8 Yr",
                  "assets/teachers.png"),
              _teacherCard(context,"Sumi Miss", "ENGLISH", "5 Yr",
                  "assets/teachers.png"),
            ],
          ),
        ),

          const SizedBox(height: 24),

          // ✅ Check Your Schedules
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Check Your Schedules",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () {
                   Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ScheduleListScreen()),
              );
                }, 
                child: const Text(
                "View All",
                style: TextStyle(color: Colors.blue),
              ),)
              
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 120,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _scheduleCard("NOTICE",
                    Icons.notifications),
                _scheduleCard("ENGLISH",
                    Icons.menu_book),
                _scheduleCard("MALAYALAM",
                    Icons.language),
                _scheduleCard("PSYCHOLO...",
                    Icons.psychology),
                _scheduleCard("CHEMISTRY",
                    Icons.science),
                _scheduleCard("PHYSICS",
                    Icons.auto_awesome),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // ✅ Other Details (FAQs)
          const Text(
            "Other Details",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          _faqTile("Who should join this batch?"),
          _faqTile("Till when Can I have the access of the batch?"),
          _faqTile("Classes will be live or recorded?"),
          _faqTile("Can I get refund after batch purchase?"),
        ],
      ),
    );
  }

  // ✅ Teacher card widget
 // ✅ Teacher Card Widget (Fixed)
static Widget _teacherCard(
  BuildContext context,
  String name,
  String subject,
  String experience,
  String imageUrl,
) {
  return Container(
    width: 120,
    margin: const EdgeInsets.only(right: 16),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      color: const Color.fromARGB(255, 236, 229, 229),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 6,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Teacher Image with Name Overlay
        Stack(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.asset(
                imageUrl, // Placeholder image
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              // Image.network(
              //   imageUrl,
              //   height: 160,
              //   width: double.infinity,
              //   fit: BoxFit.cover,
              // ),
            ),
            Positioned(
              bottom: 5,
              left: 2,
              right: 2,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 6),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
                alignment: Alignment.center,
                child: Text(
                  name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),

        // Subject + Experience + Arrow
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subject,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "Exp: $experience",
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  _showTeacherPopup(context);
                },
                child: const Icon(Icons.arrow_forward, size: 18, color: Colors.teal),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}



  // ✅ Schedule card widget
  static Widget _scheduleCard(String title,final IconData icon) {
    return Container(
      width: 90,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        border: Border.all(color: Colors.teal.shade100),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
              radius: 20,
              backgroundColor: Colors.blue.withOpacity(0.15),
              child: Icon(icon, color: Colors.blue, size: 22),
            ),
          const SizedBox(height: 6),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  // ✅ FAQ expansion tile
  static Widget _faqTile(String question) {
    return ExpansionTile(
      title: Text(
        question,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
      ),
      children: const [
        Padding(
          padding: EdgeInsets.all(12.0),
          child: Text(
            "Answer will go here...",
            style: TextStyle(color: Colors.black54, fontSize: 13),
          ),
        )
      ],
    );
  }
}


  // Horizontal info card
  Widget _infoCard(String title, String subtitle) {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey.shade100,
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.teal,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, color: Colors.black87),
          ),
        ],
      ),
    );
  }

  // Info rows
  Widget _infoRow(String iconUrl, String? title, String value,
      {bool highlight = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.network(iconUrl, height: 28, width: 28),
        const SizedBox(width: 12),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: const TextStyle(fontSize: 15, color: Colors.black87),
              children: [
                if (title != null)
                  TextSpan(
                    text: "$title ",
                    style: const TextStyle(
                        fontWeight: FontWeight.w500, color: Colors.grey),
                  ),
                TextSpan(
                  text: value,
                  style: TextStyle(
                    fontWeight: highlight ? FontWeight.bold : FontWeight.normal,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }




class TeacherCard extends StatelessWidget {
  final String name;
  final String subject;
  final String experience;
  final String imageUrl;

  const TeacherCard({
    super.key,
    required this.name,
    required this.subject,
    required this.experience,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              imageUrl, // Placeholder image
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            )
            
            // Image.network(
            //   imageUrl,
            //   height: 90,
            //   width: double.infinity,
            //   fit: BoxFit.cover,
            // ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Text(name,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 4),
                Text(
                  subject,
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
                Text(
                  "Exp: $experience",
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// -------------------------
/// TEACHERS LIST SCREEN
/// -------------------------
class TeachersListScreen extends StatelessWidget {
  const TeachersListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final teachers = [
      {
        "name": "Nisam Sir",
        "subject": "ENGLISH",
        "exp": "1 Yr",
        "image": "assets/teachers.png"
      },
      {
        "name": "Faris Sir",
        "subject": "ENGLISH",
        "exp": "8 Yr",
        "image": "assets/teachers.png"
      },
      {
        "name": "Sumi Miss",
        "subject": "ENGLISH",
        "exp": "2 Yr",
        "image": "assets/teachers.png"
      },
      {
        "name": "Sajimol Ma'am",
        "subject": "MALAYALAM",
        "exp": "5 Yr",
        "image": "assets/teachers.png"
      },
      {
        "name": "Liya Ma'am",
        "subject": "ENGLISH",
        "exp": "3 Yr",
        "image": "assets/teachers.png"
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Your Teachers")),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.8,
          ),
          itemCount: teachers.length,
          itemBuilder: (context, index) {
            final t = teachers[index];
            return TeacherCard(
              name: t["name"]!,
              subject: t["subject"]!,
              experience: t["exp"]!,
              imageUrl: t["image"]!,
            );
          },
        ),
      ),
    );
  }
}
