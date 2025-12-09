import 'package:flutter/material.dart';
import '../pages/dashboard_page.dart';
import '../pages/add_record_page.dart';
import '../pages/record_list_page.dart';

class NavigationMenu extends StatelessWidget {
  final int selectedIndex;

  const NavigationMenu({super.key, required this.selectedIndex});

  void _onItemTapped(BuildContext context, int index) {
    if (index == selectedIndex) return;

    switch (index) {
      case 0:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const DashboardPage()),
        );
        break;
      case 1:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const AddRecordPage()),
        );
        break;
      case 2:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const RecordListPage()),
        );
        break;
      case 3:
        Navigator.pushReplacementNamed(context, '/login');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(
            color: Color(0xFFCE93D8), // Light purple border
            width: 1.5,
          ),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: selectedIndex,

        // ⭐ FORCE LABELS TO ALWAYS SHOW
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: true,

        // COLORS
        selectedItemColor: const Color(0xFF6A1B9A),
        unselectedItemColor: const Color(0xFF9C27B0),

        // FONT STYLES
        selectedLabelStyle: const TextStyle(
          fontFamily: 'TheSeason',
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(
          fontFamily: 'TheSeason',
          fontSize: 12,
        ),

        onTap: (index) => _onItemTapped(context, index),

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'home'),
          BottomNavigationBarItem(icon: Icon(Icons.add_circle_outline), label: 'add record'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'history'),
          BottomNavigationBarItem(icon: Icon(Icons.logout), label: 'logout'),
        ],
      ),
    );
  }
}
