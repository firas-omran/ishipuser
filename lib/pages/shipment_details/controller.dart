import 'dart:async';
import 'dart:io';

import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import '../../api/error_handler.dart';
import '../../api/errors.dart';
import '../../controllers/app_controller.dart';
import '../../data/models/inventory/shipment_details_resp.dart';
import '../../res/app_colors.dart';
import '../../data/repositories/inventory_repository.dart';

class DetailsShipmentPageController extends GetxController {
  var carId = Get.arguments;
  DetailsShipmentPageController({required this.carId});

  ShipmentDetailsResp? shipmentDetailsResponse;
  var carData;
  RxBool loading = false.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    await fetchShipment();
  }

  Future<void> fetchShipment() async {
    try {
      changeLoading();
      shipmentDetailsResponse = await inventoryRepository.detailsShipment(
        token: appController.userManager.token.toString(),
        shipmentId: int.parse(carId),
      );
      carData = shipmentDetailsResponse!.result;
    } catch (e) {
      Get.back();
      ErrorHandler(exception: e).handlelError();
    } finally {
      var shipmentResult = shipmentDetailsResponse?.result;
      changeLoading();
    }
  }

  void changeLoading() {
    loading.value = !loading.value;
  }

  void updateImageIndex(int index) {
    currentImageIndex.value = index;
  }

  @override
  void onClose() {
    super.onClose();
  }

  var currentImageIndex = 0.obs;
  final SwiperController swiperController = SwiperController();

  var timelineItems = [
    {"status": "status", "date": "2025-03-27"},
    {"status": "status", "date": "2025-03-28"},
    {"status": "status", "date": "2025-03-29"},
    {"status": "status", "date": "2025-03-30"},
  ].obs;

  var currentStep = 1.obs;

  List<dynamic> get reversedImages => carData.images.reversed.toList();

  void onImageChanged(int index) {
    currentImageIndex.value = (carData.images.length - 1) - index;
  }

  void nextImage() {
    if (currentImageIndex.value < carData.images.length - 1) {
      swiperController.previous();
    }
  }

  void previousImage() {
    if (currentImageIndex.value > 0) {
      swiperController.next();
    }
  }

  bool isPreviousButtonEnabled() {
    return currentImageIndex.value > 0;
  }

  bool isNextButtonEnabled() {
    return currentImageIndex.value < carData.images.length - 1;
  }

  Future<void> shareCarDetails() async {
    String year = carData.year.toString();
    String make = carData.make.toString();
    String color = carData.color.toString();
    String model = carData.model.toString();
    String vin = carData.vin.toString();
    String lotNum = carData.lotNum.toString();
    String? POL = carData.warehouse?.city.toString();
    String keysNum = carData.keysNum.toString();
    String title = carData.title.toString();

    try {
      String carDetails =
          "vin='$vin',\ncolor='$color',\nmake='$make',\nmodel='$model'";
      String encodedDetails = Uri.encodeComponent(carDetails);
      final Uri whatsappUrl = Uri.parse("whatsapp://send?text=$encodedDetails");

      print("URL: $whatsappUrl");
      bool canLaunch = await canLaunchUrl(whatsappUrl);
      print("Can launch URL: $canLaunch");

      if (canLaunch) {
        await launchUrl(
          whatsappUrl,
          mode: LaunchMode.externalNonBrowserApplication,
        );
        print("WhatsApp launched successfully");
      } else {
        Get.snackbar('خطأ', 'لا يمكن فتح WhatsApp، تأكد من تثبيته');
        print("Cannot launch WhatsApp - not found");
      }
    } catch (e) {
      Get.snackbar('خطأ', 'حدث خطأ: $e');
      print("Error: $e");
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

  Future<File?> downloadFileLoadingPlan(String fileName) async {
    File? loadingPlan;
    try {
      loadingPlan = await inventoryRepository.downloadFileLoadingPlan(
        token: appController.userManager.token.toString(),
        shipmentId: int.parse(carId),
        fileName: fileName,
      );
      return loadingPlan;
    } catch (e) {
      Get.back();
      ErrorHandler(exception: e).handlelError();
    }
  }

  Future<File?> downloadFilebillOfLoading(String fileName) async {
    File? loadingPlan;
    try {
      loadingPlan = await inventoryRepository.downloadFilebillOfLoading(
        token: appController.userManager.token.toString(),
        shipmentId: int.parse(carId),
        fileName: fileName,
      );
      return loadingPlan;
    } catch (e) {
      Get.back();
      ErrorHandler(exception: e).handlelError();
    }
  }

  // دالة لاستخراج اسم الأيقونة من HTML
  String extractIconName(String? iconHtml) {
    if (iconHtml == null) return 'info';
    final regex = RegExp(r'icon-([a-z-]+)');
    final match = regex.firstMatch(iconHtml!);
    return match?.group(1) ??
        'info'; // قيمة افتراضية إذا لم يتم العثور على الأيقونة
  }

  // دالة لتحويل اسم الأيقونة إلى FeatherIcons
  IconData getIconData(String iconName) {
    switch (iconName) {
      case 'plus':
        return FeatherIcons.plus;
      case 'edit':
        return FeatherIcons.edit;
      case 'link':
        return FeatherIcons.link;
      case 'delete':
        return FeatherIcons.trash;
      case 'log-in':
        return FeatherIcons.logIn;
      default:
        return Icons.info; // أيقونة افتراضية
    }
  }

  // دالة لتحويل لون Hex إلى Color
  Color parseColor(String color) {
    try {
      return Color(int.parse('0xFF${color.substring(1)}'));
    } catch (e) {
      return Colors.grey; // لون افتراضي في حالة الخطأ
    }
  }

  Future<void> launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      appController.showMessage('Could not launch URL');
      ErrorHandler(exception: "Could not launch URL").handlelError();
    }
  }
}
