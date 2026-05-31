import 'package:get/get.dart';

import 'controller.dart';

class SettingsPageBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(SettingsPageController());
  }
}
