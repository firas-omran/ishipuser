
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../background_service.dart';

class ContactInfoRegisterPageController extends GetxController {
  RxBool loading = false.obs;

  final companyNameController = TextEditingController();
  final countryController = TextEditingController();
  final phoneController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final stateController = TextEditingController();
  final cityController = TextEditingController();
  final zipController = TextEditingController();
  final faxController = TextEditingController();
  final addressController = TextEditingController();

  Future<void> submit() async {
    loading.value = true;
    try {
      await Future.delayed(Duration(seconds: 2)); // simulate API call
      appController.showMessage("Company registration successful");
      Get.back();
    } catch (e) {
      appController.showMessage("Something went wrong");
    } finally {
      loading.value = false;
    }
  }
}