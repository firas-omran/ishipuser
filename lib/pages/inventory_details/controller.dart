import 'dart:async';

import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import '../../api/error_handler.dart';
import '../../controllers/app_controller.dart';
import '../../data/models/inventory/delete_image_resp.dart';
import '../../data/models/inventory/inventory_details_resp.dart';
import '../../data/repositories/inventory_repository.dart';
import '../../res/app_colors.dart';

class DetailsInventoryPageController extends GetxController {
  var carId = Get.arguments;
  DetailsInventoryPageController({required this.carId});

  InventoryDetailsResp? inventoryDetailsResponse;
  var carData;
  RxBool loading = false.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    await fetchInventory();
  }

  Future<void> fetchInventory() async {
    try {
      changeLoading();
      inventoryDetailsResponse = await inventoryRepository.detailsInventory(
        token: appController.userManager.token.toString(),
        inventoryId: int.parse(carId),
      );
      carData = inventoryDetailsResponse!.result;
    } catch (e) {
      Get.back();
      ErrorHandler(exception: e).handlelError();
    } finally {
      var inventoryResult = inventoryDetailsResponse?.result;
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
    String title = carData.title == 0 ? 'No' : 'Yes';
    String key = carData.keysNum == 0 ? 'No' : 'Yes';
    String container = carData.shipment?.number ?? '';
    String booking = carData.shipment?.bookingNumber ?? '';
    String etdDate = carData.shipment?.departureDay != null
        ? '${carData.shipment!.departureDay.year.toString()}:'
            '${carData.shipment!.departureDay.month.toString().padLeft(2, '0')}:'
            '${carData.shipment!.departureDay.day.toString().padLeft(2, '0')}'
        : '';
    String etaDate = carData.shipment?.arrivalDay != null
        ? '${carData.shipment!.arrivalDay.year.toString()}:'
            '${carData.shipment!.arrivalDay.month.toString().padLeft(2, '0')}:'
            '${carData.shipment!.arrivalDay.day.toString().padLeft(2, '0')}'
        : '';

    try {
      print(("carDetails"));
      print(booking);
      String carDetails =
          "${year}, ${make}, ${model},\nLot=$lotNum,\nChassis=$vin,\nETD=$etdDate,\nETA=$etaDate,\nContainer=$container,\nBooking=$booking,\nColor=$color,\nTitle=$title,\nKey=$key";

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
        appController.showMessage('Cannot Open WhatsApp');
        throw ErrorHandler(exception: "Cannot Open WhatsApp").rethrowError();
      }
    } catch (e) {
      appController.showMessage('Cannot Open WhatsApp');
      throw ErrorHandler(exception: "Cannot Open WhatsApp").rethrowError();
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

  // دالة لاستخراج اسم الأيقونة من HTML
  String extractIconName(String iconHtml) {
    final regex = RegExp(r'icon-([a-z-]+)');
    final match = regex.firstMatch(iconHtml);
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
}
