import 'package:flutter/material.dart';

class TestSeriesTab extends StatefulWidget {
  const TestSeriesTab({super.key});

  @override
  State<TestSeriesTab> createState() => _TestSeriesTabState();
}

class _TestSeriesTabState extends State<TestSeriesTab> {
  // ✅ Filter states
  bool attempted = false;
  bool nonAttempted = false;
  bool resume = false;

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
            return Container(
              height: MediaQuery.of(context).size.height * 0.55,
              child: Row(
                children: [
                  // ✅ Left blue tab
                  Container(
                    width: 120,
                    color: Colors.teal.withOpacity(0.1),
                    child: const Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: Text(
                          "Attempt Status",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),

                  // ✅ Right filters list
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
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold),
                              ),
                              IconButton(
                                icon: const Icon(Icons.close),
                                onPressed: () => Navigator.pop(context),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),

                          // Checkboxes
                          CheckboxListTile(
                            title: const Text("Attempted"),
                            value: attempted,
                            onChanged: (val) {
                              setSheetState(() => attempted = val ?? false);
                            },
                          ),
                          CheckboxListTile(
                            title: const Text("NonAttempted"),
                            value: nonAttempted,
                            onChanged: (val) {
                              setSheetState(() => nonAttempted = val ?? false);
                            },
                          ),
                          CheckboxListTile(
                            title: const Text("Resume"),
                            value: resume,
                            onChanged: (val) {
                              setSheetState(() => resume = val ?? false);
                            },
                          ),

                          const Spacer(),

                          // Buttons Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton(
                                onPressed: () {
                                  setSheetState(() {
                                    attempted = false;
                                    nonAttempted = false;
                                    resume = false;
                                  });
                                },
                                child: const Text("Clear All"),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  // Apply filter logic here
                                  Navigator.pop(context);
                                },
                                child: const Text("Apply Filter"),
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
    return Column(
      children: [
        // ✅ Filters aligned top-right
        Align(
          alignment: Alignment.topRight,
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: OutlinedButton.icon(
              onPressed: () => _openFilterSheet(context),
              icon: const Icon(Icons.filter_list),
              label: const Text("Filters"),
            ),
          ),
        ),
        const SizedBox(height: 80),
        const Text("No Tests found!",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text("Looks like there are no Tests available.",
            style: TextStyle(color: Colors.black54)),
      ],
    );
  }
}
