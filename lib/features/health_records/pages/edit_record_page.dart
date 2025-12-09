// lib/features/health_records/pages/edit_record_page.dart
import 'package:flutter/material.dart';
import '../data/health_db.dart';
import '../data/health_record_model.dart';
import 'dashboard_page.dart';

class EditRecordPage extends StatefulWidget {
  final HealthRecord record;
  const EditRecordPage({super.key, required this.record});

  @override
  State<EditRecordPage> createState() => _EditRecordPageState();
}

class _EditRecordPageState extends State<EditRecordPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController steps;
  late TextEditingController calories;
  late TextEditingController water;

  @override
  void initState() {
    super.initState();
    steps = TextEditingController(text: widget.record.steps.toString());
    calories = TextEditingController(text: widget.record.calories.toString());
    water = TextEditingController(text: widget.record.water.toString());
  }

  Future<void> update() async {
    if (_formKey.currentState!.validate()) {
      final updated = HealthRecord(
        id: widget.record.id,
        date: widget.record.date,
        steps: int.parse(steps.text),
        calories: int.parse(calories.text),
        water: int.parse(water.text),
      );

      await HealthDB.instance.updateRecord(updated);

      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Record Updated")));

      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const DashboardPage()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const DashboardPage()));
        return false;
      },
      child: Scaffold(
        appBar: AppBar(title: const Text("Edit Record"), centerTitle: true),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Text("Date: ${widget.record.date}"),
                TextFormField(
                  controller: steps,
                  decoration: const InputDecoration(labelText: "Steps"),
                  keyboardType: TextInputType.number,
                  validator: (v) => v!.isEmpty ? "Enter steps" : null,
                ),
                TextFormField(
                  controller: calories,
                  decoration: const InputDecoration(labelText: "Calories"),
                  keyboardType: TextInputType.number,
                  validator: (v) => v!.isEmpty ? "Enter calories" : null,
                ),
                TextFormField(
                  controller: water,
                  decoration: const InputDecoration(labelText: "Water (ml)"),
                  keyboardType: TextInputType.number,
                  validator: (v) => v!.isEmpty ? "Enter water" : null,
                ),
                const SizedBox(height: 20),
                ElevatedButton(onPressed: update, child: const Text("Update")),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
