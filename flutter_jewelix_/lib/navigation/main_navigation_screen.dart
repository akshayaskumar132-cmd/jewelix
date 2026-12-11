import 'package:flutter/material.dart';
import 'package:flutter_jewelix_/dashboard/dashboard_screen.dart';
import 'package:flutter_jewelix_/navigation/scan_tab_screen.dart';
import 'package:flutter_jewelix_/profile%20management/profile_management.dart';
import 'package:flutter_jewelix_/recently%20added%20screen/recently_added_screen.dart';
import 'package:flutter_jewelix_/stock/low_stock.dart';

/// Main app shell hosting the primary screens inside a BottomNavigationBar.
class MainNavigationScreen extends StatefulWidget {
  final int initialIndex;

  const MainNavigationScreen({
    super.key,
    this.initialIndex = 0,
  });

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  static const Color primaryBlue = Color(0xFF003FAD);

  late int _currentIndex;

  static const List<String> _titles = [
    'Home Dashboard',
    'Scan & Identify',
    'Low Stock Overview',
    'Recently Added Jewellery',
  ];

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex.clamp(0, _titles.length - 1);
  }

  void _onTabSelected(int index) {
    if (index == _currentIndex) return;
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF191A20),
      appBar: AppBar(
        backgroundColor: const Color(0xFF191A20),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          _titles[_currentIndex],
          style: const TextStyle(fontSize: 15),
        ),
        actions: [
          IconButton(
            tooltip: 'Profile & Account',
            icon: const Icon(Icons.person_outline, size: 20),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ProfileScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: [
            DashboardScreen(
              showShell: false,
              onTabSelected: _onTabSelected,
            ),
            ScanTabScreen(
              onTabSelected: _onTabSelected,
            ),
            LowStockScreen(
              showShell: false,
              onTabSelected: _onTabSelected,
            ),
            RecentlyAddedScreen(
              showShell: false,
              onTabSelected: _onTabSelected,
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabSelected,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: primaryBlue,
        unselectedItemColor: Colors.black54,
        selectedFontSize: 10,
        unselectedFontSize: 10,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            activeIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.center_focus_strong),
            label: 'Scan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory_2_outlined),
            activeIcon: Icon(Icons.inventory_2),
            label: 'Low Stock',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            activeIcon: Icon(Icons.access_time_filled),
            label: 'Recent',
          ),
        ],
      ),
    );
  }
}
