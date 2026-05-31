import 'package:get/get.dart';

import '../../data/repositories/personal_info_repository.dart';
import 'controller.dart';

class PersonalInfoPageBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(PersonalInfoRepository());
    Get.put(PersonalInfoPageController());
  }
}
