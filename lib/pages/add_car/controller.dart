import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/models/auth/Login_resp.dart';

class AddCarPageController extends GetxController {
  RxBool loading = false.obs;
  var vin = ''.obs;

  var vintextController = TextEditingController().obs;
  var year = '2019'.obs;
  var make = 'LEXUS'.obs;
  var model = 'RX 450H BA'.obs;
  var color = 'BEIGE'.obs;

  final lastScanned = ''.obs; // Keeps track of the last scanned value
  final debounceDuration =
      Duration(seconds: 2); // Time before a duplicate is allowed
  DateTime? lastScanTime; // Tracks the last scan time
  // Function to handle scanned barcode
  void handleScannedBarcode(String barcode) {
    final currentTime = DateTime.now();
    if (barcode != lastScanned.value ||
        lastScanTime == null ||
        currentTime.difference(lastScanTime!) > debounceDuration) {
      lastScanned.value = barcode;
      lastScanTime = currentTime;
      vin.value = barcode;
      vintextController.value =
          TextEditingController(text: vin.value.toString());
      Get.back();
    }
  }

  void updateVin(String newVin) {
    vin.value = newVin;
  }

  @override
  void onInit() {
    super.onInit();
  }

  void changeLoading() {
    loading.value = !loading.value;
  }
}
