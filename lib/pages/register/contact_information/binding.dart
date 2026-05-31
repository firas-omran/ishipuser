import 'package:get/get.dart';

import '../../../data/repositories/auth_repository.dart';
import 'controller.dart';

class RegisterPageBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(ContactInfoRegisterPageController());
    Get.put(AuthRepository());
  }
}
