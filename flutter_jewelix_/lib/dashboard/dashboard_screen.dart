
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {

  int selectedIndex = 0;

  final Color primaryBlue = const Color(0xFF003FAD);

  @override
  Widget build(BuildContext context) {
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

      body: SafeArea(
        child: Container(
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

                          CircleAvatar(
                            radius: 14,
                            backgroundColor: const Color(0xFFF0EFF7),
                            child: const Text(
                              "EV",
                              style: TextStyle(
                                fontSize: 9,
                                color: Colors.black87,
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
                                        showMessage(
                                          "Scan Piece selected",
                                        );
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
                                        showMessage(
                                          "Upload selected",
                                        );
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
                          showMessage("Low Stock Alerts selected");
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
                              showMessage("View all pieces selected");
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

              // Bottom Navigation Bar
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
        ),
      ),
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
        showMessage("$name selected");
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
          showMessage("$label page selected");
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
