import 'package:flutter/material.dart';
import '../data/health_db.dart';
import '../data/health_record_model.dart';
import '../widgets/navigation_menu.dart';
import 'dashboard_page.dart';

class AddRecordPage extends StatefulWidget {
  const AddRecordPage({super.key});

  @override
  State<AddRecordPage> createState() => _AddRecordPageState();
}

class _AddRecordPageState extends State<AddRecordPage> {
  final _formKey = GlobalKey<FormState>();
  final stepsController = TextEditingController();
  final caloriesController = TextEditingController();
  final waterController = TextEditingController();
  String selectedDate = DateTime.now().toString().substring(0, 10);

  Future<void> _saveRecord() async {
    if (_formKey.currentState!.validate()) {
      try {
        final record = HealthRecord(
          date: selectedDate,
          steps: int.parse(stepsController.text),
          calories: int.parse(caloriesController.text),
          water: int.parse(waterController.text),
        );

        final id = await HealthDB.instance.insertRecord(record);
        print("Inserted record id: $id");

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Record Added")));

        stepsController.clear();
        caloriesController.clear();
        waterController.clear();

        setState(() {});
      } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Error: $e")));
      }
    }
  }

  Future<void> pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2022),
      lastDate: DateTime(2030),
    );
    if (date != null) {
      setState(() => selectedDate = date.toIso8601String().substring(0, 10));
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

          // Gradient background
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF004AAD), Color(0xFFCB6CE6)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
          ),

          // Light purple bottom border
          bottom: const PreferredSize(
            preferredSize: Size.fromHeight(1.5),
            child: Divider(height: 1, thickness: 1.5, color: Color(0xFFD8B4E2)),
          ),

          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back,
              color: Color.fromARGB(255, 255, 255, 255),
            ),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const DashboardPage()),
              );
            },
          ),

          title: const Text(
            "Add Record",
            style: TextStyle(
              fontFamily: "TheSeason",
              fontWeight: FontWeight.w700,
              fontSize: 22,
              color: Color.fromARGB(255, 255, 255, 255),
            ),
          ),
        ),

        bottomNavigationBar: const NavigationMenu(selectedIndex: 1),

        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                Text(
                  "Date: $selectedDate",
                  style: const TextStyle(fontSize: 16, fontFamily: "TheSeason"),
                ),
                const SizedBox(height: 5),

                ElevatedButton(
                  onPressed: pickDate,
                  child: const Text("Pick Date"),
                ),

                const SizedBox(height: 15),

                TextFormField(
                  controller: stepsController,
                  decoration: const InputDecoration(labelText: "Steps"),
                  keyboardType: TextInputType.number,
                  validator: (v) =>
                      v == null || v.isEmpty ? "Enter steps" : null,
                ),

                const SizedBox(height: 15),

                TextFormField(
                  controller: caloriesController,
                  decoration: const InputDecoration(labelText: "Calories"),
                  keyboardType: TextInputType.number,
                  validator: (v) =>
                      v == null || v.isEmpty ? "Enter calories" : null,
                ),

                const SizedBox(height: 15),

                TextFormField(
                  controller: waterController,
                  decoration: const InputDecoration(labelText: "Water (ml)"),
                  keyboardType: TextInputType.number,
                  validator: (v) =>
                      v == null || v.isEmpty ? "Enter water intake" : null,
                ),

                const SizedBox(height: 25),

                // ⭐ Gradient Save Button ⭐
                Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF004AAD), Color(0xFFCB6CE6)],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ElevatedButton(
                    onPressed: _saveRecord,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Save",
                      style: TextStyle(
                        fontFamily: "TheSeason",
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
