import 'package:get/get.dart';

import '../../data/repositories/auth_repository.dart';
import 'controller.dart';

class LoginPageBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(LoginPageController());
    Get.put(AuthRepository());
  }
}
