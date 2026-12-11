
import 'package:flutter/material.dart';
import 'package:flutter_jewelix_/identification%20screen/identification_scree.dart';
import 'package:flutter_jewelix_/navigation/main_navigation_screen.dart';
import 'package:flutter_jewelix_/profile%20management/profile_management.dart';

class RecentlyAddedScreen extends StatefulWidget {
  final bool showShell;
  final ValueChanged<int>? onTabSelected;

  const RecentlyAddedScreen({
    super.key,
    this.showShell = true,
    this.onTabSelected,
  });

  @override
  State<RecentlyAddedScreen> createState() =>
      _RecentlyAddedScreenState();
}

class _RecentlyAddedScreenState
    extends State<RecentlyAddedScreen> {

  final TextEditingController searchController =
      TextEditingController();

  int selectedNav = 3;

  final Color primaryBlue = const Color(0xFF003FAD);

  final List<Map<String, dynamic>> jewelleryItems = [
    {
      "name": "Ceylon Sapphire Ring",
      "price": "£4,850",
      "lot": "LOT-4091",
      "metal": "AU-750",
      "weight": "2.10 CT",
      "verification": "98%",
      "time": "14m ago",
      "day": "TODAY",
      "icon": Icons.diamond,
      "color": const Color(0xFFDCE3E9),
    },
    {
      "name": "Art Deco Emerald Pendant",
      "price": "£6,200",
      "lot": "LOT-4090",
      "metal": "PT-950",
      "weight": "1.65 CT",
      "verification": "95%",
      "time": "2h ago",
      "day": "TODAY",
      "icon": Icons.diamond_outlined,
      "color": const Color(0xFFE1E2DF),
    },
    {
      "name": "Victorian Hinged Bangle",
      "price": "£2,950",
      "lot": "LOT-4088",
      "metal": "AU-750",
      "weight": "28.4 G",
      "verification": "96%",
      "time": "Yesterday",
      "day": "YESTERDAY",
      "icon": Icons.watch_outlined,
      "color": const Color(0xFFE3E1DD),
    },
  ];

  List<Map<String, dynamic>> get filteredItems {
    String query = searchController.text.toLowerCase();

    if (query.isEmpty) {
      return jewelleryItems;
    }

    return jewelleryItems.where((item) {
      return item["name"].toString().toLowerCase().contains(query) ||
          item["lot"].toString().toLowerCase().contains(query) ||
          item["metal"].toString().toLowerCase().contains(query);
    }).toList();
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
      margin: const EdgeInsets.fromLTRB(8, 2, 8, 0),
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

              // Page Heading
              Row(
                children: [

                  const Expanded(
                    child: Text(
                      "Recently Added",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const Text(
                    "12 THIS WEEK",
                    style: TextStyle(
                      fontSize: 9,
                      color: Colors.black54,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 9),

              // Search Bar
              SizedBox(
                height: 37,
                child: TextField(
                  controller: searchController,

                  onChanged: (value) {
                    setState(() {});
                  },

                  style: const TextStyle(fontSize: 10),

                  decoration: InputDecoration(
                    hintText: "Search hallmark, metal, or lot ID",
                    hintStyle: const TextStyle(
                      fontSize: 10,
                      color: Colors.grey,
                    ),

                    prefixIcon: const Icon(
                      Icons.search,
                      size: 16,
                    ),

                    suffixIcon: searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(
                              Icons.close,
                              size: 15,
                            ),
                            onPressed: () {
                              searchController.clear();
                              setState(() {});
                            },
                          )
                        : null,

                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 8,
                    ),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),

                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Jewellery List
              Expanded(
                child: filteredItems.isEmpty
                    ? const Center(
                        child: Text(
                          "No jewellery items found",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      )
                    : ListView(
                        padding: EdgeInsets.zero,
                        children: [

                          // Today Section
                          if (filteredItems.any(
                            (item) => item["day"] == "TODAY",
                          )) ...[
                            sectionHeading("TODAY"),

                            ...filteredItems
                                .where((item) =>
                                    item["day"] == "TODAY")
                                .map((item) => Padding(
                                      padding:
                                          const EdgeInsets.only(
                                        bottom: 8,
                                      ),
                                      child: jewelleryCard(item),
                                    )),
                          ],

                          // Yesterday Section
                          if (filteredItems.any(
                            (item) => item["day"] == "YESTERDAY",
                          )) ...[
                            sectionHeading("YESTERDAY"),

                            ...filteredItems
                                .where((item) =>
                                    item["day"] == "YESTERDAY")
                                .map((item) => Padding(
                                      padding:
                                          const EdgeInsets.only(
                                        bottom: 8,
                                      ),
                                      child: jewelleryCard(item),
                                    )),
                          ],
                        ],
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
                        Icons.inventory_2_outlined,
                        "Low Stock",
                        2,
                      ),

                      bottomNavItem(
                        Icons.access_time_filled,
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
          "Recently Added Jewellery",
          style: TextStyle(fontSize: 15),
        ),
      ),
      body: SafeArea(child: content),
    );
  }

  // Section Heading
  Widget sectionHeading(String title) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 8,
        top: 2,
      ),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 9,
          color: Colors.black54,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  // Jewellery Card
  Widget jewelleryCard(Map<String, dynamic> item) {
    return InkWell(
      onTap: () {
        showItemDetails(item);
      },

      child: Container(
        padding: const EdgeInsets.all(8),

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
                  height: 49,
                  width: 49,

                  decoration: BoxDecoration(
                    color: item["color"] as Color,
                    borderRadius: BorderRadius.circular(4),
                  ),

                  child: Icon(
                    item["icon"] as IconData,
                    size: 27,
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
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,

                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        "${item["lot"]} · ${item["metal"]} · "
                        "${item["weight"]}",

                        style: const TextStyle(
                          fontSize: 8,
                          color: Colors.black54,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        "AI Verified · ${item["verification"]}",

                        style: const TextStyle(
                          fontSize: 9,
                          color: Color(0xFF003FAD),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 4),

                // Price and Time
                Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.end,
                  children: [

                    Text(
                      item["price"],
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Text(
                      item["time"],
                      style: const TextStyle(
                        fontSize: 8,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Item Details Dialog
  void showItemDetails(Map<String, dynamic> item) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(item["name"]),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Lot ID: ${item["lot"]}"),
              Text("Metal: ${item["metal"]}"),
              Text("Weight: ${item["weight"]}"),
              Text("Price: ${item["price"]}"),
              Text("AI Verification: ${item["verification"]}"),
            ],
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Close"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.push(
                  this.context,
                  MaterialPageRoute(
                    builder: (_) => const IdentificationResultScreen(),
                  ),
                );
              },
              child: const Text("View Appraisal"),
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

        if (index != 3) {
          _navigateToTab(index);
        }
      },

      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 9,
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

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
