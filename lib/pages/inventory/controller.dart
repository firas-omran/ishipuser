import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ishipuserapp/res/app_colors.dart';

import '../../api/error_handler.dart';
import '../../controllers/app_controller.dart';
import '../../data/models/inventory/inventory_resp.dart';
import '../../data/repositories/inventory_repository.dart';

class InventoryPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabControllerInventory;
  var selectedTabIndexInventory =
      0.obs; // لتتبع التبويب المختار في CupertinoTabBar

  @override
  void onInit() {
    tabControllerInventory = TabController(length: 2, vsync: this);
    // ربط TabController مع selectedTabIndex
    tabControllerInventory.addListener(() {
      selectedTabIndexInventory.value = tabControllerInventory.index;
    });
    super.onInit();
  }

  void changeTabIndex(int index) {
    selectedTabIndexInventory.value = index;
    tabControllerInventory
        .animateTo(index); // مزامنة TabBarView مع CupertinoTabBar
  }

  @override
  void onClose() {
    tabControllerInventory.dispose();
    super.onClose();
  }
}
