import 'package:get/get.dart';

import '../../data/repositories/auth_repository.dart';
import '../../widgets/appbar/drawer/drawerController.dart';
import 'controller.dart';

class DashboardPageBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(DashboardPageController());
    Get.put(AuthRepository());
  }
}
