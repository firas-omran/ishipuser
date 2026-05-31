import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ishipuserapp/api/api_admin.dart';

import '../../api/error_handler.dart';
import '../../controllers/app_controller.dart';
import '../../data/models/auth/Login_resp.dart';
import '../../data/repositories/auth_repository.dart';
import '../../routes.dart';

class ForgetPasswordPageController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  RxBool loading = false.obs;
  RxBool isPasswordVisible = false.obs;
  RxString errorMessage = ''.obs;
  LoginResp? loginResponse;

  var emailError = Rx<String?>('');
  var passwordError = Rx<String?>('');

  ///TODO: Remove on production
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
  }

  void changeLoading() {
    loading.value = !loading.value;
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  bool validateForm() {
    bool isValid = true;

    if (emailController.text.isEmpty) {
      emailError.value = "Please enter email";
      isValid = false;
    } else {
      emailError.value = '';
    }
    if (passwordController.text.isEmpty) {
      passwordError.value = "Please enter password";
      isValid = false;
    } else {
      passwordError.value = '';
    }
    return isValid;
  }

  Future<void> login() async {
    try {
      changeLoading();
      loginResponse = await authRepository.login(
          emailController.text.trim(), passwordController.text.trim());

      appController.userManager.setFromLogIn(loginResponse!);
      apiAdmin.setToken = loginResponse?.result?.token;
      await Get.offAllNamed(Pages.Home.value);
    } catch (e) {
      print(e.toString());
      ErrorHandler(exception: e).handlelError();
    } finally {
      changeLoading();
    }
  }
}
