import 'dart:io';

import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:ishipuserapp/api/api_admin.dart';
import 'package:ishipuserapp/sercives/notification_service.dart';

import 'background_service.dart';
import 'controllers/app_storage.dart';

class InitialBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(ApiAdmin());
    Get.put(AppStorage());
  }
}
