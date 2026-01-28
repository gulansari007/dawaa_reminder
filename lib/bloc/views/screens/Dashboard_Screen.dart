// bloc/views/screens/Dashboard_Screen.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE), // Soft light background
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              _buildHeader(),
              const SizedBox(height: 25),
              _buildDateStrip(),
              const SizedBox(height: 30),
              const Text(
                "Today's Schedule",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1C1E),
                ),
              ),
              const SizedBox(height: 15),
              Expanded(
                child: _buildMedicationList(),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          
        },
        label: const Text("Add Medicine"),
        icon: const Icon(Icons.add),
        backgroundColor: const Color(0xFF4361EE),
        foregroundColor: Colors.white,
      ),
    );
  }

  // 1. Header Section
  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Hello, User",
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            Text(
              DateFormat('EEEE, MMM d').format(DateTime.now()),
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const CircleAvatar(
          radius: 25,
          backgroundColor: Color(0xFFE0E7FF),
          child: Icon(Icons.person, color: Color(0xFF4361EE)),
        )
      ],
    );
  }

  // 2. Horizontal Date Strip
  Widget _buildDateStrip() {
    return SizedBox(
      height: 90,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 7,
        itemBuilder: (context, index) {
          DateTime date = DateTime.now().add(Duration(days: index));
          bool isSelected = index == 0; // Highlight today
          return Container(
            width: 65,
            margin: const EdgeInsets.fromLTRB(0,0,15,0),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFF4361EE) : Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                )
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  DateFormat('EEE').format(date),
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  date.day.toString(),
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // 3. Daily Medication List
  Widget _buildMedicationList() {
    // Dummy Data for UI testing
    final List<Map<String, dynamic>> meds = [
      {"name": "Aspirin", "time": "08:30 AM", "taken": true, "type": "Pill"},
      {"name": "Panadol", "time": "01:00 PM", "taken": false, "type": "Syrup"},
      {"name": "Vitamin C", "time": "08:00 PM", "taken": false, "type": "Pill"},
    ];

    return ListView.builder(
      itemCount: meds.length,
      itemBuilder: (context, index) {
        final med = meds[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey.shade100),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            leading: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFF0F3FF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                med['type'] == "Pill" ? Icons.medication : Icons.water_drop,
                color: const Color(0xFF4361EE),
              ),
            ),
            title: Text(
              med['name'],
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            subtitle: Text(med['time']),
            trailing: Icon(
              med['taken'] ? Icons.check_circle : Icons.radio_button_unchecked,
              color: med['taken'] ? Colors.green : Colors.grey,
              size: 30,
            ),
          ),
        );
      },
    );
  }
}