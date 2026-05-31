import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';

import '../../background_service.dart';
import '../../data/repositories/inventory_repository.dart';
import '../../sercives/notification_service.dart';
import 'controller.dart';

class CreateInventoryPageBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateInventoryPageController>(
        () => CreateInventoryPageController(),
        fenix: true);
    Get.put(InventoryRepository());
  }
}
