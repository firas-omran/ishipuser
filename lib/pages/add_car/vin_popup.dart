import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import 'BarcodeScannerPage.dart';
import 'controller.dart';

class VinPopup extends StatelessWidget {
  final AddCarPageController addCarPageController = Get.find();
  final TextEditingController vinController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return CupertinoPopupSurface(
      child: Container(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('SCAN OR ENTER VIN',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            // رسم توضيحي (Placeholder)
            Icon(CupertinoIcons.barcode_viewfinder,
                size: 100, color: CupertinoColors.systemGrey),
            SizedBox(height: 16),
            // زر Turn On Scanner
            CupertinoButton.filled(
              child: Text('TURN ON SCANNER'),
              onPressed: () async {
                // طلب إذن الكاميرا
                var status = await Permission.camera.request();
                if (status.isGranted) {
                  // فتح صفحة المسح
                  String? scannedVin =
                      await Get.to(() => BarcodeScannercPage());
                  if (scannedVin != null) {
                    addCarPageController.updateVin(scannedVin);
                    Get.back(); // إغلاق الـ Pop-up
                  }
                } else {
                  Get.snackbar('Error', 'Camera permission denied');
                }
              },
            ),
            SizedBox(height: 16),
            Text('OR', style: TextStyle(color: CupertinoColors.systemGrey)),
            SizedBox(height: 16),
            // اختيار نوع المركبة
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Select Vehicle Type *'),
                Row(
                  children: [
                    Text('AUTOMOBILE',
                        style: TextStyle(color: CupertinoColors.systemGrey)),
                    Icon(CupertinoIcons.chevron_down, size: 16),
                  ],
                ),
              ],
            ),
            SizedBox(height: 16),
            // حقل إدخال VIN يدوياً
            CupertinoTextField(
              controller: vinController,
              placeholder: 'Enter VIN',
              decoration: BoxDecoration(
                border: Border.all(color: CupertinoColors.systemGrey),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            SizedBox(height: 16),
            // أزرار Close و Decode
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CupertinoButton(
                  child: Text('Close'),
                  onPressed: () {
                    Get.back();
                  },
                ),
                CupertinoButton.filled(
                  child: Text('Decode'),
                  onPressed: () {
                    if (vinController.text.isNotEmpty) {
                      addCarPageController.updateVin(vinController.text);
                      Get.back();
                    } else {
                      Get.snackbar('Error', 'Please enter a VIN');
                    }
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
