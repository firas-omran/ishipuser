import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../data/repositories/inventory_repository.dart';
import '../../res/app_colors.dart';
import '../../routes.dart';
import '../../widgets/appbar/simple_appbar.dart';
import '../Car/index.dart';
import '../inventory_details/controller.dart';
import '../inventory_details/index.dart';
import '../shipment/index.dart';
import 'controller.dart';

class InventoryPage extends StatelessWidget {
  final InventoryPageController inventoryPageController =
      Get.put(InventoryPageController());

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: Stack(
        children: [
          TabBarView(
            controller: inventoryPageController.tabControllerInventory,
            children: [
              CarPage(),
              ShipmentPage(),
            ],
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 100.h,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Obx(() => Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CupertinoSegmentedControl<int>(
                        children: {
                          0: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 20.w, vertical: 10.h),
                            child: Text(
                              'Cars',
                              style: TextStyle(
                                color: inventoryPageController
                                            .selectedTabIndexInventory
                                            .value ==
                                        0
                                    ? CupertinoColors.white
                                    : Colors.black45,
                                fontWeight: inventoryPageController
                                            .selectedTabIndexInventory
                                            .value ==
                                        0
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                          ),
                          1: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 20.w, vertical: 10.h),
                            child: Text(
                              'Shipments',
                              style: TextStyle(
                                color: inventoryPageController
                                            .selectedTabIndexInventory
                                            .value ==
                                        1
                                    ? CupertinoColors.white
                                    : Colors.black45,
                                fontWeight: inventoryPageController
                                            .selectedTabIndexInventory
                                            .value ==
                                        1
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                          ),
                        },
                        onValueChanged: (int value) {
                          inventoryPageController.changeTabIndex(value);
                        },
                        groupValue: inventoryPageController
                            .selectedTabIndexInventory.value,
                        selectedColor: CupertinoColors.activeBlue,
                        unselectedColor: Colors.white,
                        borderColor: CupertinoColors.activeBlue,
                        pressedColor:
                            CupertinoColors.activeBlue.withOpacity(0.2),
                      ),
                    ],
                  )),
            ),
          ),
        ],
      ),
    );
  }
}
