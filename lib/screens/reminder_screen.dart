// screens/reminder_screen.dart
import 'package:dawaa_remind/controllers/reminder_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReminderScreen extends StatefulWidget {
  const ReminderScreen({super.key});

  @override
  State<ReminderScreen> createState() => _ReminderScreenState();
}

class _ReminderScreenState extends State<ReminderScreen> {

  final reminderController = Get.put(ReminderController());

  late var medicine;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.green,
    padding: const EdgeInsets.all(20),
  ),
  onPressed: () {
    reminderController.markTaken(medicine.id!);
  },
  child: const Text(
    '✅ TAKEN',
    style: TextStyle(fontSize: 22),
  ),
)

        ],
      ),
    );
  }
}