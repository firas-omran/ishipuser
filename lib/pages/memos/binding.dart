import 'package:get/get.dart';

import '../../data/repositories/inventory_repository.dart';
import 'controller.dart';

class MemosPageBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(InventoryRepository());
    Get.put(MemosPageController());
    //Get.put(CustomSearchController());
  }
}
