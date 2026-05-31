import 'package:get/get.dart';

import '../../data/repositories/inventory_repository.dart';
import 'controller.dart';

class ShipmentPageBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(InventoryRepository());
    Get.put(ShipmentPageController());
    //Get.put(CustomSearchController());
  }
}
