import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ishipuserapp/res/app_colors.dart';

import '../../api/error_handler.dart';
import '../../controllers/app_controller.dart';
import '../../data/models/inventory/memo_colors.dart';
import '../../data/models/inventory/memos_resp.dart';
import '../../data/repositories/inventory_repository.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class MemosPageController extends GetxController {
  var status = Get.arguments;

  MemosPageController({this.status = ''});

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  RxBool loading = false.obs;
  RxBool fetch = true.obs;
  RxBool isLoadingMore = false.obs; // للتحقق من تحميل المزيد من البيانات
  MemosResp? memosResponse;
  RxInt memosResponseLength = 0.obs;
  int page = 0; // الصفحة الحالية
  int pageSearch = 0;
  bool isSearch = false;
  final int limit = 20; // عدد العناصر في كل صفحة
  var searchQuery = ''.obs; // Observable to hold search query text
  final ScrollController scrollController = ScrollController(); // لتتبع التمرير
  final double scrollThreshold = 0.8; // عتبة التمرير (80% من الطول)
  Map<dynamic, String> memosTypesResponse = <dynamic, String>{};
  Map<String, MemosColorResp>? memosColorsResponse;
  var typeMemo = ''.obs;

  @override
  void onInit() {
    getMemosTypes();
    getMemosColors();
    fetchMemos();
    fetch.value = false;
    // إضافة مستمع للتمرير
    scrollController.addListener(_scrollListener);
    super.onInit();
  }

  @override
  void onClose() {
    scrollController
        .removeListener(_scrollListener); // إزالة المستمع عند إغلاق الكونترولر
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
      fetchMoreMemos(); // جلب المزيد من البيانات
    }
    if (scrollPercentage >= scrollThreshold &&
        !isLoadingMore.value &&
        isSearch == true) {
      pageSearch++; // زيادة الصفحة
      fetchMoreMemos(); // جلب المزيد من البيانات
    }
  }

  void changeLoading() {
    loading.value = !loading.value;
  }

  Future<void> fetchMemos() async {
    Get.put(InventoryRepository());
    try {
      changeLoading();
      if (isSearch)
        memosResponse = await inventoryRepository.searchMemos(
            appController.userManager.token,
            searchQuery.trim(),
            pageSearch,
            limit,
            typeMemo);
      else
        memosResponse = await inventoryRepository.searchMemos(
            appController.userManager.token,
            searchQuery.trim(),
            page,
            limit,
            typeMemo);

      memosResponseLength.value = memosResponse!.result!.length;
    } catch (e) {
      Get.back();
      print(e.toString());
      ErrorHandler(exception: e).handlelError();
    } finally {
      changeLoading(); // إخفاء مؤشر التحميل
    }
  }

  Future<void> fetchMoreMemos() async {
    isLoadingMore.value = true; // بدء تحميل المزيد
    try {
      final newMemos;
      if (isSearch)
        newMemos = await inventoryRepository.searchMemos(
            appController.userManager.token,
            searchQuery.trim(),
            pageSearch,
            limit,
            typeMemo);
      else
        newMemos = await inventoryRepository.searchMemos(
            appController.userManager.token,
            searchQuery.trim(),
            page,
            limit,
            typeMemo);

      // دمج البيانات الجديدة مع البيانات القديمة
      if (memosResponse != null && newMemos!.result != null) {
        memosResponse!.result!.addAll(newMemos.result!);
      } else if (newMemos!.result != null) {
        memosResponse = newMemos;
      }

      memosResponseLength.value = memosResponse!.result!.length;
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

  Future<void> getMemosTypes() async {
    try {
      //changeLoading();
      Map<dynamic, dynamic> response = (await inventoryRepository
          .getMemosTypes(appController.userManager.token))!;
      memosTypesResponse = response.map(
          (key, value) => MapEntry(int.parse(key), value["name"].toString()));
      print("memosTypesResponse");
      print(memosTypesResponse);
    } catch (e) {
      print(e.toString());
      ErrorHandler(exception: e).handlelError();
    } finally {
      //changeLoading();// Hide loading spinner
    }
  }

  Future<void> getMemosColors() async {
    try {
      //changeLoading();
      memosColorsResponse = (await inventoryRepository
          .getMemosColor(appController.userManager.token))!;
    } catch (e) {
      print(e.toString());
      ErrorHandler(exception: e).handlelError();
    } finally {
      //changeLoading();// Hide loading spinner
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
      default:
        return FontAwesomeIcons.question;
    }
  }
}
