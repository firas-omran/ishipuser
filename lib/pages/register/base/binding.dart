import 'package:get/get.dart';

import '../../../data/repositories/auth_repository.dart';
import 'controller.dart';

class RegisterPageBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(RegisterPageController());
    Get.put(AuthRepository());
  }
}
