// lib/features/health_records/pages/dashboard_page.dart
import 'package:flutter/material.dart';
import '../data/health_db.dart';
import '../widgets/navigation_menu.dart';
import 'bmi_page.dart'; // 👈 make sure this matches your BMI page file/class

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int steps = 0;
  int calories = 0;
  int water = 0;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSummary();
  }

  Future<void> _loadSummary() async {
    try {
      final all = await HealthDB.instance.getRecords();
      final today = DateTime.now().toString().substring(0, 10);

      int tSteps = 0, tCal = 0, tWater = 0;

      for (var r in all) {
        if (r.date == today) {
          tSteps += r.steps;
          tCal += r.calories;
          tWater += r.water;
        }
      }

      setState(() {
        steps = tSteps;
        calories = tCal;
        water = tWater;
        isLoading = false;
      });
    } catch (e) {
      print("Error loading dashboard summary: $e");
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false, // Disable system back
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: true,
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF004AAD), Color(0xFFCB6CE6)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          title: const Text(
            "Dashboard",
            style: TextStyle(
              fontFamily: "TheSeason",
              fontWeight: FontWeight.w700,
              fontSize: 22,
              color: Colors.white,
            ),
          ),
        ),

        bottomNavigationBar: const NavigationMenu(selectedIndex: 0),

        body: isLoading
            ? const Center(child: CircularProgressIndicator())
            : RefreshIndicator(
                onRefresh: _loadSummary,
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    _summaryCard(
                      "Steps Walked",
                      steps,
                      Icons.directions_walk,
                      Colors.green,
                    ),
                    _summaryCard(
                      "Calories Burned",
                      calories,
                      Icons.local_fire_department,
                      Colors.red,
                    ),
                    _summaryCard(
                      "Water Intake (ml)",
                      water,
                      Icons.water_drop,
                      Colors.blue,
                    ),

                    const SizedBox(height: 20),

                    // ⭐ NEW: BMI CALCULATOR CARD
                    _bmiCard(context),

                    const SizedBox(height: 30),

                    Center(
                      child: Text(
                        "Pull down to refresh",
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                          fontFamily: "TheSeason",
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  // 🌟 Beautiful Summary Card
  Widget _summaryCard(String title, int value, IconData icon, Color iconColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFD8B4E2), // Light purple border
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.15),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 34, color: iconColor),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontFamily: "TheSeason",
            fontWeight: FontWeight.w700,
            fontSize: 18,
            color: Color(0xFF6A1B9A), // Purple text
          ),
        ),
        subtitle: Text(
          value.toString(),
          style: const TextStyle(
            fontFamily: "TheSeason",
            fontWeight: FontWeight.w700,
            fontSize: 28,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }

  // 💜 BMI CARD – TAP TO GO TO BMI PAGE
  Widget _bmiCard(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const BmiPage(),
          ), // 👈 your BMI screen
        );
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xFFD8B4E2), // light purple border
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF004AAD).withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.monitor_weight,
                size: 34,
                color: Color(0xFF004AAD),
              ),
            ),
            const SizedBox(width: 16),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "BMI Calculator",
                    style: TextStyle(
                      fontFamily: "TheSeason",
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                      color: Color(0xFF6A1B9A),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Check your Body Mass Index",
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.black54,
                      fontFamily: "TheSeason",
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
