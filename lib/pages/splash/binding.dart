import 'package:get/get.dart';

import 'controller.dart';

class SplashPageBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(SplashPageController());
  }
}
