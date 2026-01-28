// controllers/scan_controller.dart
import 'dart:io';
import 'package:dawaa_remind/services/ocr_services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';


class ScanController extends GetxController {
  final OcrService _ocrService = OcrService();
  final ImagePicker _picker = ImagePicker();

  var isScanning = false.obs;
  var scannedText = ''.obs;
  var medicines = <String>[].obs;

  Future<void> scanPrescription() async {
    final image = await _picker.pickImage(source: ImageSource.camera);
    if (image == null) return;

    isScanning.value = true;

    final text = await _ocrService.scanImage(File(image.path));
    scannedText.value = text;

    medicines.value = _extractMedicines(text);

    isScanning.value = false;
  }

  List<String> _extractMedicines(String text) {
    final lines = text.split('\n');

    return lines
        .where((line) =>
            line.length > 5 &&
            RegExp(r'[A-Za-z]').hasMatch(line) &&
            !line.toLowerCase().contains('tablet') &&
            !line.toLowerCase().contains('mg'))
        .toList();
  }

  @override
  void onClose() {
    _ocrService.dispose();
    super.onClose();
  }
}
