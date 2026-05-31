import 'package:flutter/cupertino.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:ishipuserapp/pages/add_car/index.dart';
import 'package:ishipuserapp/res/app_colors.dart';

import '../../api/api_admin.dart';
import '../../api/error_handler.dart';
import '../../controllers/app_controller.dart';
import '../../data/models/inventory/memo_colors.dart';
import '../../data/models/inventory/memos_resp.dart';
import '../../data/models/inventory/status_resp.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/repositories/inventory_repository.dart';
import '../../routes.dart';
import '../add_car/test.dart';
import '../create_inventory/index.dart';
import '../inventory/controller.dart';
import '../inventory/index.dart';
import '../inventory_details/controller.dart';
import '../inventory_details/index.dart';
import '../settings/index.dart';
import 'index.dart';

class DashboardPageController extends GetxController {
  RxBool loading = false.obs;
  List<StatusCount>? statusCount;
  MemosResp? memosResponse;
  RxInt memosResponseLength = 0.obs;
  Map<String, MemosColorResp>? memosColorsResponse;

  final Map<String, Map<String, dynamic>> statusConfig = {
    "New": {"icon": CupertinoIcons.hammer, "number": 1},
    "Pickup Pending": {"icon": CupertinoIcons.search, "number": 2},
    "Picked up": {"icon": CupertinoIcons.bell, "number": 3},
    "On Hand": {"icon": CupertinoIcons.bolt, "number": 4},
    "Ready To Load": {"icon": CupertinoIcons.star, "number": 5},
    "Loaded": {"icon": CupertinoIcons.eye, "number": 6},
    "Shipped": {"icon": CupertinoIcons.car_detailed, "number": 7},
    "Arrived": {"icon": CupertinoIcons.check_mark, "number": 8},
    "Unloaded": {"icon": CupertinoIcons.creditcard, "number": 9},
    "Gated Out": {"icon": CupertinoIcons.clock, "number": 10},
    "Archived": {"icon": CupertinoIcons.pencil, "number": 11},
    "Quickly Saved": {"icon": CupertinoIcons.question, "number": 12},
    "Cancelled": {"icon": CupertinoIcons.question, "number": 13},
    "Released": {"icon": CupertinoIcons.question, "number": 14},
  };

  @override
  void onInit() {
    super.onInit();
    fetchStatus();
    getMemosColors();
    fetchActiveMemos();
  }

  void changeLoading() {
    loading.value = !loading.value;
  }

  Future<void> logout() async {
    try {
      changeLoading();
      var logoutResponse =
          await authRepository.logout(appController.userManager.token);

      await apiAdmin.removeToken();
      await appController.logout();
      await Get.offAllNamed(Pages.Login.value);
    } catch (e) {
      print(e.toString());
      ErrorHandler(exception: e).handlelError();
    } finally {
      changeLoading();
    }
  }

  Future<void> fetchStatus() async {
    Get.put(InventoryRepository());
    try {
      changeLoading();
      statusCount = await inventoryRepository.getStatus();
    } catch (e) {
      Get.back();
      print(e.toString());
      ErrorHandler(exception: e).handlelError();
    } finally {
      changeLoading(); // إخفاء مؤشر التحميل
    }
  }

  Future<void> fetchActiveMemos() async {
    Get.put(InventoryRepository());
    try {
      memosResponse = await inventoryRepository
          .getActiveMemos(appController.userManager.token);
      memosResponseLength.value = memosResponse!.result!.length;
    } catch (e) {
      Get.back();
      print(e.toString());
      ErrorHandler(exception: e).handlelError();
    } finally {}
  }

  Future<void> getMemosColors() async {
    try {
      //changeLoadingMemos();
      memosColorsResponse = (await inventoryRepository
          .getMemosColor(appController.userManager.token))!;
    } catch (e) {
      print(e.toString());
      ErrorHandler(exception: e).handlelError();
    } finally {
      //changeLoadingMemos();// Hide loading spinner
    }
  }

  Color hexToColor(String? hex) {
    if (hex == null) {
      return AppColors.primaryColor;
    } else {
      hex = hex.replaceAll('#', '');
      return Color(int.parse('FF$hex', radix: 16));
    }
  }

  IconData getIconFromString(String iconString) {
    switch (iconString) {
      case 'fa fa-archive':
        return FontAwesomeIcons.archive;
      case 'fa fa-bookmark':
        return FontAwesomeIcons.bookmark;
      case 'fa fa-plus':
        return FontAwesomeIcons.plus;
      case 'fa fa-info':
        return FontAwesomeIcons.info;
      case 'fa fa-check':
        return FontAwesomeIcons.check;
      case 'fa fa-exclamation-circle':
        return FontAwesomeIcons.exclamationCircle;
      case 'fa fa-heart':
        return FontAwesomeIcons.heart;

      // New icons from API
      case 'fas fa-star':
      case 'fas fa-star fa-beat':
        return FontAwesomeIcons.solidStar;

      case 'fas fa-truck-pickup':
        return FontAwesomeIcons.truckPickup;

      case 'fas fa-home':
        return FontAwesomeIcons.house;

      case 'fas fa-luggage-cart':
        return FontAwesomeIcons.luggageCart;

      case 'fas fa-ship':
        return FontAwesomeIcons.ship;

      case 'fas fa-cog':
      case 'fas fa-cog fa-spin':
        return FontAwesomeIcons.cog;

      case 'fas fa-anchor':
        return FontAwesomeIcons.anchor;

      default:
        return FontAwesomeIcons.question;
    }
  }
}
