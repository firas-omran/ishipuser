import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:ishipuserapp/pages/invoice/index.dart';
import 'package:ishipuserapp/pages/memos/index.dart';

import '../../api/api_admin.dart';
import '../../api/error_handler.dart';
import '../../controllers/app_controller.dart';
import '../../data/repositories/auth_repository.dart';
import '../../routes.dart';
import '../Car/controller.dart';
import '../Car/index.dart';
import '../add_car/test.dart';
import '../create_inventory/index.dart';
import '../dashboard/index.dart';
import '../inventory/controller.dart';
import '../inventory/index.dart';
import '../inventory_details/controller.dart';
import '../inventory_details/index.dart';
import '../invoice/controller.dart';
import '../memos/controller.dart';
import '../settings/index.dart';
import '../shipment/controller.dart';
import 'index.dart';

class HomePageController extends GetxController {
  RxBool loading = false.obs;
  RxInt currentIndex = 0.obs;
  var selectedIndex = 0.obs;
  List<String> nameLabelsTabBar = [
    "Home",
    "Inventories",
    "Create",
    "Invoices",
    "Alerts"
  ];
  late CupertinoTabController tabController;
  final Map<int, Widget> pages = {};
  final List<GlobalKey<NavigatorState>> navigatorKeys =
      List.generate(5, (index) => GlobalKey<NavigatorState>());

  @override
  void onInit() {
    super.onInit();
  }

  void changeLoading() {
    loading.value = !loading.value;
  }

  void goToHome() {
    navigatorKeys[0].currentState?.popUntil((route) => route.isFirst);
    currentIndex.value = 0;
    tabController.index = 0; // Switch to Home tab
    loadPage(currentIndex.value);
  }

  void loadPage(int index) {
    // إزالة الصفحة المخزنة لإجبار إعادة تحميلها
    pages.remove(index);
    // إذا كان التاب هو InventoryPage، نحذف الكنترولر حتى يتم إعادة تحميله
    if (index == 1) {
      //if (index == 1 || index ==0)

      Get.delete<CarPageController>();
      Get.delete<InventoryPageController>();
      Get.delete<ShipmentPageController>();
    }
    if (index == 3) {
      //if (index == 1 || index ==0)
      Get.delete<InvoicePageController>();
    }
    if (index == 4) {
      //if (index == 1 || index ==0)
      Get.delete<MemosPageController>();
    }
    switch (index) {
      case 0:
        pages[index] = DashboardPage();
        break;
      case 1:
        pages[index] = InventoryPage();
        break;
      case 2:
        pages[index] =
            CreateInventoryPage(); // سيتم استدعاء API عند إعادة بناء الصفحة
        break;
      case 3:
        pages[index] = InvoicePage(); // سيتم استدعاء API عند إعادة بناء الصفحة
        break;
      case 4:
        pages[index] = MemosPage(); // سيتم استدعاء API عند إعادة بناء الصفحة
        break;
    }
  }

  Route? generateRoute(RouteSettings settings, int index) {
    if (settings.name == '/details_inventory' && index == 1) {
      Get.delete<DetailsInventoryPageController>(); // حذف الـ Controller القديم
      final carId = settings.arguments; // استخراج الـ arguments
      Get.put(DetailsInventoryPageController(
          carId: carId)); // إضافة الـ Controller الجديد
      return CupertinoPageRoute(
        builder: (context) => DetailsInventoryPage(),
        settings: RouteSettings(name: '/details_inventory'),
      );
    } else if (settings.name == '/car_page' && index == 0) {
      Get.delete<CarPageController>();
      final status = settings.arguments;
      Get.put(CarPageController(status: status));
      return CupertinoPageRoute(
        builder: (context) => CarPage(),
        settings: RouteSettings(name: '/car_page'),
      );
    }
    return null; // إرجاع null إذا لم يتحقق الشرط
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
}
