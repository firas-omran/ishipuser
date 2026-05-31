import 'dart:async';

import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import '../../api/error_handler.dart';
import '../../controllers/app_controller.dart';
import '../../data/models/inventory/invoice_details_resp.dart';
import '../../data/repositories/inventory_repository.dart';
import '../../res/app_colors.dart';

class DetailsInvoicePageController extends GetxController {
  var invoiceId = Get.arguments;
  DetailsInvoicePageController({required this.invoiceId});

  InvoiceDetailsResp? invoiceDetailsResponse;
  var invoiceData;
  RxBool loading = false.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    await fetchInvoice();
  }

  Future<void> fetchInvoice() async {
    try {
      changeLoading();
      invoiceDetailsResponse = await inventoryRepository.detailsInvoice(
        token: appController.userManager.token.toString(),
        invoiceId: int.parse(invoiceId),
      );
      invoiceData = invoiceDetailsResponse!.result;
    } catch (e) {
      Get.back();
      ErrorHandler(exception: e).handlelError();
    } finally {
      var invoiceResult = invoiceDetailsResponse?.result;
      changeLoading();
    }
  }

  void changeLoading() {
    loading.value = !loading.value;
  }

  @override
  void onClose() {
    super.onClose();
  }
}
