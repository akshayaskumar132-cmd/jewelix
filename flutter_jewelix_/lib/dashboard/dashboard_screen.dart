
import 'package:flutter/material.dart';
import 'package:flutter_jewelix_/identification%20screen/identification_scree.dart';
import 'package:flutter_jewelix_/navigation/main_navigation_screen.dart';
import 'package:flutter_jewelix_/navigation/scan_flow.dart';
import 'package:flutter_jewelix_/profile%20management/profile_management.dart';

class DashboardScreen extends StatefulWidget {
  final bool showShell;
  final ValueChanged<int>? onTabSelected;

  const DashboardScreen({
    super.key,
    this.showShell = true,
    this.onTabSelected,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {

  int selectedIndex = 0;

  final Color primaryBlue = const Color(0xFF003FAD);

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

          // Main Dashboard Content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Header
                  Row(
                    children: [

                      Container(
                        height: 29,
                        width: 29,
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
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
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

                      // Identify and Catalog Section
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),

                        decoration: BoxDecoration(
                          color: primaryBlue,
                          borderRadius: BorderRadius.circular(8),
                        ),

                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [

                            Row(
                              children: [
                                const Expanded(
                                  child: Text(
                                    "AI HALLMARK & GEM ID",
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 9,
                                      letterSpacing: 1,
                                    ),
                                  ),
                                ),

                                const Icon(
                                  Icons.center_focus_strong,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ],
                            ),

                            const Text(
                              "Identify & Catalog Piece",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            Row(
                              children: [

                                Expanded(
                                  child: SizedBox(
                                    height: 38,
                                    child: ElevatedButton.icon(
                                      onPressed: () {
                                        ScanFlow.startCameraScan(context);
                                      },

                                      icon: const Icon(
                                        Icons.camera_alt_outlined,
                                        size: 14,
                                      ),

                                      label: const Text(
                                        "Scan Piece",
                                        style: TextStyle(fontSize: 10),
                                      ),

                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.white,
                                        foregroundColor:
                                            const Color(0xFF003FAD),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(4),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(width: 7),

                                Expanded(
                                  child: SizedBox(
                                    height: 38,
                                    child: OutlinedButton.icon(
                                      onPressed: () {
                                        ScanFlow.startGalleryUpload(context);
                                      },

                                      icon: const Icon(
                                        Icons.file_upload_outlined,
                                        size: 14,
                                      ),

                                      label: const Text(
                                        "Upload",
                                        style: TextStyle(fontSize: 10),
                                      ),

                                      style: OutlinedButton.styleFrom(
                                        foregroundColor: Colors.white,
                                        side: const BorderSide(
                                          color: Colors.white38,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(4),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Statistics Cards
                      Row(
                        children: [

                          Expanded(
                            child: statisticCard(
                              "Total pieces",
                              "142",
                              "+12 this week",
                              Icons.inventory_2_outlined,
                            ),
                          ),

                          const SizedBox(width: 8),

                          Expanded(
                            child: statisticCard(
                              "Vault valuation",
                              "£318,400",
                              "94% verified",
                              Icons.account_balance_wallet_outlined,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      // Low Stock Alerts
                      InkWell(
                        onTap: () {
                          _navigateToTab(2);
                        },

                        child: Container(
                          padding: const EdgeInsets.all(10),

                          decoration: BoxDecoration(
                            color: const Color(0xFFF4F1FC),
                            border: Border.all(
                              color: const Color(0xFFE0DCEC),
                            ),
                            borderRadius: BorderRadius.circular(7),
                          ),

                          child: Row(
                            children: [

                              Container(
                                height: 32,
                                width: 32,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF2B66F),
                                  borderRadius:
                                      BorderRadius.circular(4),
                                ),

                                child: const Icon(
                                  Icons.inventory_2_outlined,
                                  color: Color(0xFF8B5217),
                                  size: 17,
                                ),
                              ),

                              const SizedBox(width: 9),

                              const Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Low stock alerts",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 11,
                                      ),
                                    ),
                                    SizedBox(height: 3),
                                    Text(
                                      "4 categories below threshold",
                                      style: TextStyle(
                                        fontSize: 9,
                                        color: Colors.black54,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const Icon(
                                Icons.chevron_right,
                                size: 17,
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 14),

                      // Recently Added Heading
                      Row(
                        children: [

                          const Expanded(
                            child: Text(
                              "Recently added",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          TextButton(
                            onPressed: () {
                              _navigateToTab(3);
                            },
                            child: const Text(
                              "View all",
                              style: TextStyle(
                                color: Color(0xFF003FAD),
                                fontSize: 9,
                              ),
                            ),
                          ),
                        ],
                      ),

                      // Jewellery Item 1
                      jewelleryCard(
                        "Ceylon Sapphire Ring",
                        "AU-750 · 2.10 CT",
                        "£4,850",
                        "98% AI match",
                        Icons.diamond,
                        const Color(0xFFD7DFE9),
                      ),

                      const SizedBox(height: 7),

                      // Jewellery Item 2
                      jewelleryCard(
                        "Art Deco Emerald Pendant",
                        "PT-950 · 1.65 CT",
                        "£6,200",
                        "95% AI match",
                        Icons.diamond_outlined,
                        const Color(0xFFE1DEDC),
                      ),

                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),

              // Bottom Navigation Bar (only when shown standalone)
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
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [

                      bottomNavItem(
                        Icons.dashboard,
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
                        Icons.history,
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
          "Home Dashboard",
          style: TextStyle(fontSize: 15),
        ),
      ),
      body: SafeArea(child: content),
    );
  }

  // Statistics Card
  Widget statisticCard(
    String title,
    String value,
    String subtitle,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(9),

      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: Colors.grey.shade300,
        ),
        borderRadius: BorderRadius.circular(7),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            title,
            style: const TextStyle(
              fontSize: 9,
              color: Colors.black54,
            ),
          ),

          const SizedBox(height: 5),

          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 3),

          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 9,
              color: Color(0xFF003FAD),
            ),
          ),
        ],
      ),
    );
  }

  // Jewellery Card
  Widget jewelleryCard(
    String name,
    String details,
    String price,
    String match,
    IconData icon,
    Color background,
  ) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const IdentificationResultScreen(),
          ),
        );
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

        child: Row(
          children: [

            Container(
              height: 43,
              width: 43,

              decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.circular(4),
              ),

              child: Icon(
                icon,
                size: 25,
                color: const Color(0xFF66758A),
              ),
            ),

            const SizedBox(width: 9),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    details,
                    style: const TextStyle(
                      fontSize: 8,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 4),

            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [

                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  match,
                  style: const TextStyle(
                    fontSize: 8,
                    color: Color(0xFF003FAD),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Bottom Navigation Item
  Widget bottomNavItem(
    IconData icon,
    String label,
    int index,
  ) {
    bool isSelected = selectedIndex == index;

    return InkWell(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });

        if (index != 0) {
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
              size: 17,
              color: isSelected
                  ? primaryBlue
                  : Colors.black54,
            ),

            const SizedBox(height: 3),

            Text(
              label,
              style: TextStyle(
                fontSize: 8,
                color: isSelected
                    ? primaryBlue
                    : Colors.black54,
                fontWeight: isSelected
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Message
  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 1),
      ),
    );
  }
}
