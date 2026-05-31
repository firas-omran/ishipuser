import 'package:get/get.dart';

import '../../data/repositories/inventory_repository.dart';
import 'controller.dart';

class InvoicePageBinding implements Bindings {
  @override
  void dependencies() {
    Get.put(InventoryRepository());
    Get.put(InvoicePageController());
    //Get.put(CustomSearchController());
  }
}
