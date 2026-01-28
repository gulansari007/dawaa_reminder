// controllers/reminder_controller.dart
import 'package:dawaa_remind/modals/medicine_modal.dart';
import 'package:dawaa_remind/services/database_service.dart';
import 'package:dawaa_remind/services/notification_services.dart';
import 'package:dawaa_remind/services/sms_services.dart';
import 'package:dawaa_remind/services/voice_service.dart';
import 'package:dawaa_remind/widgets/time_logic.dart';
import 'package:get/get.dart';

import 'package:timezone/timezone.dart' as tz;

class ReminderController extends GetxController {
  final DatabaseService _db = DatabaseService();
  final NotificationService _notifier = NotificationService();

  final SmsService _sms = SmsService();
  final VoiceService _voice = VoiceService();

  var medicines = <MedicineModel>[].obs;

  @override
  void onInit() {
    _notifier.init();
    loadMedicines();
    super.onInit();
    _voice.init();
  _notifier.init();
  restorePendingReminders();
  }

  //
  

  Future<void> addMedicine(String name, String frequency) async {
  final times = calculateTimes(frequency);

  for (final time in times) {
    final medicine = MedicineModel(
      name: name,
      time: time,
    );

    await _db.insertMedicine(medicine);
    medicines.add(medicine);

    _scheduleSingleReminder(medicine);
    startMissedDoseTimer(medicine.id!);
  }
}
//

void _scheduleSingleReminder(MedicineModel med) {
  final parts = med.time.split(':');
  final now = tz.TZDateTime.now(tz.local);

  final scheduledTime = tz.TZDateTime(
    tz.local,
    now.year,
    now.month,
    now.day,
    int.parse(parts[0]),
    int.parse(parts[1]),
  );

  _notifier.scheduleNotification(
    id: med.id ?? DateTime.now().millisecondsSinceEpoch,
    title: 'Medicine Reminder',
    body: 'Time to take ${med.name}',
    time: scheduledTime,
  );
}


  // void _scheduleReminders(String name, List<String> times) {
  //   for (int i = 0; i < times.length; i++) {
  //     final parts = times[i].split(':');
  //     final now = tz.TZDateTime.now(tz.local);

  //     final scheduledTime = tz.TZDateTime(
  //       tz.local,
  //       now.year,
  //       now.month,
  //       now.day,
  //       int.parse(parts[0]),
  //       int.parse(parts[1]),
  //     );

  //     _notifier.scheduleNotification(
  //       id: DateTime.now().millisecondsSinceEpoch + i,
  //       title: 'Medicine Reminder',
  //       body: 'Time to take $name',
  //       time: scheduledTime,
  //     );
  //   }
  // }

  Future<void> loadMedicines() async {
    medicines.value = await _db.getMedicines();
  }

  //

  void startMissedDoseTimer(int medicineId) {
  Future.delayed(const Duration(minutes: 30), () async {
    final medicine =
        medicines.firstWhereOrNull((m) => m.id == medicineId);

    if (medicine != null && medicine.status == 'pending') {
      await _db.updateStatus(medicineId, 'missed');

      _scheduleLoudAlert(medicine.name);
    }
  });
}

//

void _scheduleLoudAlert(String name) {
  final now = tz.TZDateTime.now(tz.local);

  _notifier.scheduleNotification(
    id: DateTime.now().millisecondsSinceEpoch,
    title: 'Missed Medicine',
    body: 'You missed $name. Please take it now.',
    time: now.add(const Duration(seconds: 5)),
  );
}


//
Future<void> markTaken(int id) async {
  await _db.updateStatus(id, 'taken');
  await loadMedicines();
}
//

Future<void> handleMissedDose(MedicineModel med) async {
  await _db.updateStatus(med.id!, 'missed');
  _scheduleLoudAlert(med.name);

  // optional caregiver alert
  await _sms.sendAlert(
    phone: '+91XXXXXXXXXX',
    medicine: med.name,
  );
}

//

Future<void> restorePendingReminders() async {
  final meds = await _db.getMedicines();

  for (final med in meds) {
    if (med.status == 'pending') {
      _scheduleSingleReminder(med);
    }
  }

  medicines.value = meds;
}

//

void speakReminder(String medicine) {
  _voice.speak("Time to take $medicine");
}

//

void speakIfPending(MedicineModel med) {
  if (med.status == 'pending') {
    _voice.speak(
      "It is time to take ${med.name}",
    );
  }
}
//

double getWeeklyAdherence() {
  if (medicines.isEmpty) return 0;

  final taken = medicines.where((m) => m.status == 'taken').length;
  return (taken / medicines.length) * 100;
}
//

String adherenceLabel(double percent) {
  if (percent >= 90) return 'Excellent';
  if (percent >= 70) return 'Needs Attention';
  return 'High Risk';
}

}
