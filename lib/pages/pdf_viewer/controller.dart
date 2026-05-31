import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:io';
import 'package:ishipuserapp/data/models/inventory/inventory_details_resp.dart';
import 'package:ishipuserapp/data/models/inventory/shippers_resp.dart';
import 'package:ishipuserapp/res/app_colors.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';

import '../../api/error_handler.dart';
import '../../controllers/app_controller.dart';
import '../../data/models/inventory/inventory_resp.dart';
import '../../data/models/inventory/shipment_resp.dart';
import '../../data/repositories/inventory_repository.dart';

class FileViewerPageController extends GetxController {
  File? file = Get.arguments;
  FileViewerPageController({required this.file});
  RxBool loading = false.obs;

  void changeLoading() {
    loading.value = !loading.value;
  }

  // دالة للتعامل مع التنزيل أو المشاركة
  Future<void> downloadOrShareFile() async {
    changeLoading();
    try {
      if (Platform.isAndroid) {
        bool permissionGranted = true;
        var androidInfo = await DeviceInfoPlugin().androidInfo;
        var sdkInt = androidInfo.version.sdkInt;
        if (sdkInt < 29) {
          permissionGranted = await Permission.storage.request().isGranted;
        }

        if (permissionGranted) {
          // نقل الملف إلى مجلد التنزيلات
          final downloadsDir = Directory('/storage/emulated/0/Download');
          final fileName = file?.path.split('/').last;
          final finalFilePath = '${downloadsDir.path}/$fileName';
          await file?.copy(finalFilePath);

          appController
              .showMessage('File downloaded to Downloads: $finalFilePath');
        } else {
          appController.showMessage('Storage permission denied');
        }
      } else if (Platform.isIOS) {
        // على iOS، استخدام share_plus للمشاركة
        await Share.shareXFiles(
          [XFile(file!.path)],
          text: 'Download PDF',
        );
        print('File shared on iOS');
      }
    } catch (e) {
      print('Error downloading/sharing file: $e');
      appController.showMessage('Error: $e');
    } finally {
      changeLoading();
    }
  }
}
