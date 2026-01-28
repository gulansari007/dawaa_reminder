// services/sms_services.dart


import 'package:another_telephony/telephony.dart';

class SmsService {
  final Telephony _telephony = Telephony.instance;

  Future<void> sendAlert({
    required String phone,
    required String medicine,
  }) async {
    await _telephony.sendSms(
      to: phone,
      message:
          '⚠️ ALERT: Missed medicine detected.\nMedicine: $medicine\nPlease check immediately.',
    );
  }
}
