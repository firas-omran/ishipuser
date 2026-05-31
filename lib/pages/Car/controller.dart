import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../api/error_handler.dart';
import '../../controllers/app_controller.dart';
import '../../data/models/inventory/inventory_resp.dart';
import '../../data/repositories/inventory_repository.dart';
import '../../res/app_colors.dart';

class CarPageController extends GetxController {
  var status = Get.arguments;
  CarPageController({this.status = ''});
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  RxBool loading = false.obs;
  RxBool fetch = true.obs;
  RxBool isLoadingMore = false.obs; // للتحقق من تحميل المزيد من البيانات
  InventoryResp? inventoryResponse;
  RxInt inventoryResponseLength = 0.obs;
  int page = 0; // الصفحة الحالية
  int pageSearch = 0;
  bool isSearch = false;
  final int limit = 20; // عدد العناصر في كل صفحة
  var searchQuery = ''.obs; // Observable to hold search query text
  final ScrollController scrollController = ScrollController(); // لتتبع التمرير
  final double scrollThreshold = 0.8; // عتبة التمرير (80% من الطول)

  @override
  void onInit() {
    fetchInventory();
    fetch.value = false;
    // إضافة مستمع للتمرير
    scrollController.addListener(_scrollListener);

    super.onInit();
  }

  @override
  void onClose() {
    scrollController
        .removeListener(_scrollListener); // إزالة المستمع عند إغلاق الكونترولر
    if (scrollController.hasClients) {
      scrollController
          .jumpTo(0); // إعادة تعيين الموقع لتجنب مشاكل إعادة الاستخدام
    }
    scrollController.dispose(); // تفريغ ScrollController
    super.onClose();
  }

  void _scrollListener() {
    double maxScroll = scrollController.position.maxScrollExtent;
    double currentScroll = scrollController.position.pixels;
    double scrollPercentage = currentScroll / maxScroll;

    // إذا اقترب المستخدم من النهاية بنسبة معينة (مثل 80%)
    if (scrollPercentage >= scrollThreshold &&
        !isLoadingMore.value &&
        isSearch == false) {
      page++; // زيادة الصفحة
      fetchMoreInventory(); // جلب المزيد من البيانات
    }
    if (scrollPercentage >= scrollThreshold &&
        !isLoadingMore.value &&
        isSearch == true) {
      pageSearch++; // زيادة الصفحة
      fetchMoreInventory(); // جلب المزيد من البيانات
    }
  }

  void changeLoading() {
    loading.value = !loading.value;
  }

  Future<void> fetchInventory() async {
    Get.put(InventoryRepository());
    try {
      changeLoading();
      if (isSearch)
        inventoryResponse = await inventoryRepository.searchInventory(
            appController.userManager.token,
            searchQuery.trim(),
            pageSearch,
            limit,
            status);
      else
        inventoryResponse = await inventoryRepository.searchInventory(
            appController.userManager.token,
            searchQuery.trim(),
            page,
            limit,
            status);

      inventoryResponseLength.value = inventoryResponse!.result!.length;
    } catch (e) {
      Get.back();
      print(e.toString());
      ErrorHandler(exception: e).handlelError();
    } finally {
      changeLoading(); // إخفاء مؤشر التحميل
    }
  }

  Future<void> fetchMoreInventory() async {
    isLoadingMore.value = true; // بدء تحميل المزيد
    try {
      final newInventory;
      if (isSearch)
        newInventory = await inventoryRepository.searchInventory(
            appController.userManager.token,
            searchQuery.trim(),
            pageSearch,
            limit,
            status);
      else
        newInventory = await inventoryRepository.searchInventory(
            appController.userManager.token,
            searchQuery.trim(),
            page,
            limit,
            status);

      // دمج البيانات الجديدة مع البيانات القديمة
      if (inventoryResponse != null && newInventory!.result != null) {
        inventoryResponse!.result!.addAll(newInventory.result!);
      } else if (newInventory!.result != null) {
        inventoryResponse = newInventory;
      }

      inventoryResponseLength.value = inventoryResponse!.result!.length;
      update(); // تحديث واجهة المستخدم
    } catch (e) {
      print(e.toString());
      ErrorHandler(exception: e).handlelError();
      if (isSearch)
        pageSearch--;
      else
        page--; // عودة الصفحة إلى السابقة في حالة الفشل
    } finally {
      isLoadingMore.value = false; // إنهاء تحميل المزيد
    }
  }

  Color hexToColor(String hex) {
    hex = hex.replaceAll('#', ''); // إزالة الرمز #
    return Color(
        int.parse('FF$hex', radix: 16)); // إضافة FF للشفافية وتحويل إلى Color
  }

  Color getStatusColor(String statusName) {
    // البحث عن الحالة في الـ Map
    for (var status in AppColors.statusMap.values) {
      if (status['name'] == statusName) {
        return hexToColor(status['color']!);
      }
    }
    // لون افتراضي إذا لم يتم العثور على الحالة
    return Colors.grey;
  }
}
