import 'package:flutter/material.dart';
import '../data/health_db.dart';
import '../widgets/navigation_menu.dart';
import 'dashboard_page.dart';
import 'edit_record_page.dart';

class RecordListPage extends StatefulWidget {
  const RecordListPage({super.key});

  @override
  State<RecordListPage> createState() => _RecordListPageState();
}

class _RecordListPageState extends State<RecordListPage> {
  List records = [];
  String searchText = "";

  Future<void> loadRecords() async {
    if (searchText.isEmpty) {
      records = await HealthDB.instance.getRecords();
    } else {
      records = await HealthDB.instance.searchByDate(searchText);
    }
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadRecords();
  }

  Future<void> pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );

    if (date != null) {
      setState(() {
        searchText = date.toIso8601String().substring(0, 10);
      });
      loadRecords();
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const DashboardPage()),
        );
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,

          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF004AAD), Color(0xFFCB6CE6)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
          ),

          bottom: const PreferredSize(
            preferredSize: Size.fromHeight(1.5),
            child: Divider(height: 1, thickness: 1.5, color: Color(0xFFD8B4E2)),
          ),

          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const DashboardPage()),
              );
            },
          ),

          title: const Text(
            "History",
            style: TextStyle(
              fontFamily: "TheSeason",
              fontWeight: FontWeight.w700,
              fontSize: 22,
              color: Colors.white,
            ),
          ),
        ),

        bottomNavigationBar: const NavigationMenu(selectedIndex: 2),

        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: TextEditingController(text: searchText),
                      onChanged: (value) {
                        searchText = value;
                        loadRecords();
                      },
                      decoration: InputDecoration(
                        prefixIcon: const Icon(
                          Icons.search,
                          color: Color(0xFF6A1B9A),
                        ),
                        hintText: "Search by date",
                        hintStyle: const TextStyle(fontFamily: "TheSeason"),
                        enabledBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: Color(0xFFD8B4E2),
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: Color(0xFF6A1B9A),
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  InkWell(
                    onTap: pickDate,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6A1B9A),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.calendar_today,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: records.length,
                itemBuilder: (context, index) {
                  final r = records[index];

                  return Card(
                    elevation: 3,
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: const BorderSide(
                        color: Color(0xFFD8B4E2),
                        width: 1.5,
                      ),
                    ),
                    child: ListTile(
                      title: Text(
                        r.date,
                        style: const TextStyle(
                          fontFamily: "TheSeason",
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF6A1B9A),
                        ),
                      ),

                      subtitle: Text(
                        "Steps: ${r.steps}\nCalories: ${r.calories}\nWater: ${r.water} ml",
                        style: const TextStyle(
                          fontFamily: "TheSeason",
                          fontSize: 15,
                        ),
                      ),

                      isThreeLine: true,

                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.orange),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => EditRecordPage(record: r),
                                ),
                              ).then((_) => loadRecords());
                            },
                          ),

                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () async {
                              await HealthDB.instance.deleteRecord(r.id);
                              loadRecords();
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
