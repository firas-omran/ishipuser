import 'package:get/get.dart';

import '../../controllers/app_controller.dart';
import '../../routes.dart';

class SplashPageController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    initApp();
  }

  Future initApp() async {
    await Future.wait([
      appController.loadUserData(),
      Future.delayed(Duration(seconds: 4)),
    ]).then((value) {
      if (appController.userManager.hasToken) {
        Get.offNamed(Pages.Home.value);
      } else {
        Get.offNamed(Pages.Login.value);
      }
    });
  }
}
