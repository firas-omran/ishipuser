import 'package:get/get.dart';

import '../../data/repositories/inventory_repository.dart';
import 'controller.dart';

class InventoryPageBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(InventoryRepository());
    Get.put(InventoryPageController());
    //Get.put(CustomSearchController());
  }
}
