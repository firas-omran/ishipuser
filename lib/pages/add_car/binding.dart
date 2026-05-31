import 'package:get/get.dart';

import '../../data/repositories/auth_repository.dart';
import 'controller.dart';

class AddCarPageBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(AddCarPageController());
  }
}
