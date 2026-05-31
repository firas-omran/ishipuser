import 'package:get/get.dart';

import '../../data/repositories/inventory_repository.dart';
import 'controller.dart';

class CarPageBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(InventoryRepository());
    Get.put(CarPageController());
    //Get.put(CustomSearchController());
  }
}
