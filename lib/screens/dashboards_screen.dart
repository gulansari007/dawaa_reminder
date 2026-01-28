import 'package:dawaa_remind/controllers/reminder_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class DashboardView extends StatelessWidget {
  final ReminderController controller = Get.put(ReminderController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Today’s Medicines',
          style: TextStyle(fontSize: 24),
        ),
      ),
      body: Obx(() {
        if (controller.medicines.isEmpty) {
          return const Center(
            child: Text(
              'No medicines scheduled',
              style: TextStyle(fontSize: 22),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.medicines.length,
          itemBuilder: (_, index) {
            final med = controller.medicines[index];

            return Card(
              elevation: 4,
              margin: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      med.name,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Time: ${med.time}',
                      style: const TextStyle(fontSize: 20),
                    ),
                    const SizedBox(height: 16),

                    if (med.status == 'pending')
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          padding: const EdgeInsets.all(18),
                        ),
                        onPressed: () {
                          controller.markTaken(med.id!);
                        },
                        child: const Text(
                          '✅ TAKEN',
                          style: TextStyle(fontSize: 22),
                        ),
                      )
                    else
                      Text(
                        med.status.toUpperCase(),
                        style: TextStyle(
                          fontSize: 20,
                          color: med.status == 'taken'
                              ? Colors.green
                              : Colors.red,
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
