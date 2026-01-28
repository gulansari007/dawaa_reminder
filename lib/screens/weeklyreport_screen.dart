import 'package:dawaa_remind/controllers/reminder_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class WeeklyReportView extends StatelessWidget {
  final ReminderController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Weekly Report',
          style: TextStyle(fontSize: 24),
        ),
      ),
      body: Obx(() {
        final percent = controller.getWeeklyAdherence();
        final label = controller.adherenceLabel(percent);

        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${percent.toStringAsFixed(0)}%',
                style: const TextStyle(
                  fontSize: 64,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                label,
                style: TextStyle(
                  fontSize: 28,
                  color: label == 'Excellent'
                      ? Colors.green
                      : label == 'Needs Attention'
                          ? Colors.orange
                          : Colors.red,
                ),
              ),
              const SizedBox(height: 40),

              const Text(
                'This report helps your doctor\nunderstand medicine regularity.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
            ],
          ),
        );
      }),
    );
  }
}
