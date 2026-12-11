
import 'package:flutter/material.dart';
import 'package:flutter_jewelix_/navigation/main_navigation_screen.dart';
import 'package:flutter_jewelix_/navigation/scan_flow.dart';
import 'package:flutter_jewelix_/profile%20management/profile_management.dart';

class LowStockScreen extends StatefulWidget {
  final bool showShell;
  final ValueChanged<int>? onTabSelected;

  const LowStockScreen({
    super.key,
    this.showShell = true,
    this.onTabSelected,
  });

  @override
  State<LowStockScreen> createState() => _LowStockScreenState();
}

class _LowStockScreenState extends State<LowStockScreen> {

  int selectedFilter = 0;
  int selectedNav = 2;

  final Color primaryBlue = const Color(0xFF003FAD);

  final List<Map<String, dynamic>> stockItems = [
    {
      "name": "18k Hinged Bangles",
      "sku": "SKU-BNG-750",
      "quantity": 1,
      "minimum": 5,
      "lastSold": "Last sold 2h ago",
      "status": "Critical",
      "image": Icons.watch_outlined,
    },
    {
      "name": "Platinum Pearl Drops",
      "sku": "SKU-EAR-950",
      "quantity": 1,
      "minimum": 4,
      "lastSold": "Last sold yesterday",
      "status": "Critical",
      "image": Icons.earbuds_outlined,
    },
    {
      "name": "Sapphire Cluster Rings",
      "sku": "SKU-RNG-750",
      "quantity": 2,
      "minimum": 4,
      "lastSold": "Last sold 3d ago",
      "status": "Low",
      "image": Icons.diamond_outlined,
    },
    {
      "name": "Gold Chain Necklace",
      "sku": "SKU-CHN-750",
      "quantity": 2,
      "minimum": 5,
      "lastSold": "Last sold 4d ago",
      "status": "Low",
      "image": Icons.diamond,
    },
  ];

  List<Map<String, dynamic>> get filteredItems {
    if (selectedFilter == 1) {
      return stockItems
          .where((item) => item["status"] == "Critical")
          .toList();
    }

    if (selectedFilter == 2) {
      return stockItems
          .where((item) => item["sku"].toString().contains("750"))
          .toList();
    }

    return stockItems;
  }

  void _navigateToTab(int index) {
    if (widget.onTabSelected != null) {
      widget.onTabSelected!(index);
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => MainNavigationScreen(initialIndex: index),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final content = Container(
      margin: const EdgeInsets.fromLTRB(12, 2, 12, 0),
      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: const Color(0xFFF9F8FD),
        borderRadius: BorderRadius.circular(10),
      ),

      child: Column(
        children: [

          // Header
          Row(
            children: [

              Container(
                height: 28,
                width: 28,
                decoration: BoxDecoration(
                  color: primaryBlue,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: const Icon(
                  Icons.diamond,
                  color: Colors.white,
                  size: 18,
                ),
              ),

              const SizedBox(width: 8),

              const Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      "CaratLens",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "VANCE ESTATE · CL-0482",
                      style: TextStyle(
                        fontSize: 8,
                        color: Colors.black54,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),

              InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ProfileScreen(),
                    ),
                  );
                },
                child: const CircleAvatar(
                  radius: 14,
                  backgroundColor: Color(0xFFF0EFF7),
                  child: Text(
                    "EV",
                    style: TextStyle(
                      fontSize: 9,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
            ],
          ),

              const Divider(height: 18),

              // Title
              Row(
                children: [

                  const Expanded(
                    child: Text(
                      "Low Stock Overview",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const Text(
                    "4 ALERTS",
                    style: TextStyle(
                      color: Color(0xFFB91C1C),
                      fontSize: 9,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 7),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Categories and staple SKUs below your minimum "
                  "counter threshold.",
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.black54,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // Filter Buttons
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [

                    filterButton("All (4)", 0),
                    const SizedBox(width: 6),

                    filterButton("Critical (2)", 1),
                    const SizedBox(width: 6),

                    filterButton("18k Gold", 2),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // Stock List
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: filteredItems.length,

                  itemBuilder: (context, index) {
                    final item = filteredItems[index];

                    return stockCard(item);
                  },
                ),
              ),

              // Bottom Navigation (only when shown standalone)
              if (widget.showShell)
                Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    border: Border(
                      top: BorderSide(
                        color: Color(0xFFE0DFE5),
                      ),
                    ),
                  ),

                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceAround,
                    children: [

                      bottomNavItem(
                        Icons.dashboard_outlined,
                        "Dashboard",
                        0,
                      ),

                      bottomNavItem(
                        Icons.center_focus_strong,
                        "Scan",
                        1,
                      ),

                      bottomNavItem(
                        Icons.inventory_2,
                        "Low Stock",
                        2,
                      ),

                      bottomNavItem(
                        Icons.access_time,
                        "Recent",
                        3,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        );

    if (!widget.showShell) {
      return content;
    }

    return Scaffold(
      backgroundColor: const Color(0xFF191A20),
      appBar: AppBar(
        backgroundColor: const Color(0xFF191A20),
        elevation: 0,
        title: const Text(
          "Low Stock Overview",
          style: TextStyle(fontSize: 15),
        ),
      ),
      body: SafeArea(child: content),
    );
  }

  // Filter Button
  Widget filterButton(String title, int index) {
    bool selected = selectedFilter == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFilter = index;
        });
      },

      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 5,
        ),

        decoration: BoxDecoration(
          color: selected ? primaryBlue : Colors.white,
          border: Border.all(
            color: selected
                ? primaryBlue
                : Colors.grey.shade300,
          ),
          borderRadius: BorderRadius.circular(4),
        ),

        child: Text(
          title,
          style: TextStyle(
            fontSize: 9,
            color: selected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  // Stock Item Card
  Widget stockCard(Map<String, dynamic> item) {
    bool critical = item["status"] == "Critical";

    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.all(9),

      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: Colors.grey.shade300,
        ),
        borderRadius: BorderRadius.circular(7),
      ),

      child: Column(
        children: [

          Row(
            children: [

              // Jewellery Image Placeholder
              Container(
                height: 43,
                width: 43,

                decoration: BoxDecoration(
                  color: const Color(0xFFE3E6E9),
                  borderRadius: BorderRadius.circular(4),
                ),

                child: Icon(
                  item["image"] as IconData,
                  size: 25,
                  color: const Color(0xFF66758A),
                ),
              ),

              const SizedBox(width: 9),

              // Product Details
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    Text(
                      item["name"],
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      "${item["sku"]} · ${item["quantity"]} LEFT "
                      "(MIN ${item["minimum"]})",

                      style: const TextStyle(
                        fontSize: 8,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),

              // Status Badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 7,
                  vertical: 4,
                ),

                decoration: BoxDecoration(
                  color: critical
                      ? const Color(0xFFFADADA)
                      : const Color(0xFFFFE4AE),
                  borderRadius: BorderRadius.circular(3),
                ),

                child: Text(
                  item["status"],
                  style: TextStyle(
                    fontSize: 9,
                    color: critical
                        ? const Color(0xFFB91C1C)
                        : const Color(0xFF9A5A00),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 9),

          const Divider(height: 1),

          const SizedBox(height: 7),

          // Last Sold and Restock
          Row(
            children: [

              Expanded(
                child: Text(
                  item["lastSold"],
                  style: const TextStyle(
                    fontSize: 9,
                    color: Colors.black54,
                  ),
                ),
              ),

              GestureDetector(
                onTap: () {
                  showRestockDialog(item);
                },

                child: const Text(
                  "Restock via Scan",
                  style: TextStyle(
                    fontSize: 10,
                    color: Color(0xFF003FAD),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Restock Dialog
  void showRestockDialog(Map<String, dynamic> item) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Restock via Scan"),

          content: Text(
            "Scan a new ${item["name"]} to update "
            "the inventory quantity.",
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScanFlow.startCameraScan(this.context);
              },
              child: const Text("Scan Piece"),
            ),
          ],
        );
      },
    );
  }

  // Bottom Navigation
  Widget bottomNavItem(
    IconData icon,
    String label,
    int index,
  ) {
    bool selected = selectedNav == index;

    return InkWell(
      onTap: () {
        setState(() {
          selectedNav = index;
        });

        if (index != 2) {
          _navigateToTab(index);
        }
      },

      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 8,
          horizontal: 5,
        ),

        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            Icon(
              icon,
              size: 16,
              color: selected
                  ? primaryBlue
                  : Colors.black54,
            ),

            const SizedBox(height: 3),

            Text(
              label,
              style: TextStyle(
                fontSize: 8,
                color: selected
                    ? primaryBlue
                    : Colors.black54,
                fontWeight: selected
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
