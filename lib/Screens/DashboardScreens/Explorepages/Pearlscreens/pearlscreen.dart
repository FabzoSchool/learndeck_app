import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:students_learndeck/Provider/PearlProvider.dart';
import 'package:students_learndeck/Screens/DashboardScreens/Explorepages/Pearlscreens/subjectwise.dart';

class PearlTab extends StatelessWidget {
  const PearlTab({super.key});

  static Widget _pearlCard(BuildContext context, PearlItem item, int index) {
    final provider = Provider.of<PearlProvider>(context, listen: false);

    return GestureDetector(
      onTap: () {
        provider.selectPearl(item);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const SubjectScreen()),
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
                  child: Image.asset(
                    item.imageUrl,
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.subject,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                            Text(item.subject,
                                style: const TextStyle(color: Colors.black54)),
                          ]),
                      const Icon(Icons.arrow_forward, color: Colors.teal),
                    ],
                  ),
                ),
              ],
            ),
            if (item.purchased)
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
    return Consumer<PearlProvider>(
      builder: (context, provider, child) {
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: provider.pearls.length,
          itemBuilder: (context, index) {
            final item = provider.pearls[index];
            return _pearlCard(context, item, index);
          },
        );
      },
    );
  }
}
