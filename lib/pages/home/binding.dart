import 'package:get/get.dart';

import '../../data/repositories/auth_repository.dart';
import '../../widgets/appbar/drawer/drawerController.dart';
import 'controller.dart';

class HomePageBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(HomePageController());
    Get.put(AuthRepository());
  }
}
