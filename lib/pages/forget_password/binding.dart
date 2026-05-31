import 'package:get/get.dart';

import '../../data/repositories/auth_repository.dart';
import 'controller.dart';

class ForgetPasswordPageBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(ForgetPasswordPageController());
    Get.put(AuthRepository());
  }
}
