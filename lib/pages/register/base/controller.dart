import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../controllers/app_controller.dart';

class RegisterPageController extends GetxController {
  RxBool loading = false.obs;
  RxBool isPasswordVisible = false.obs;
  RxBool isRepeatPasswordVisible = false.obs;

  Rx<String?> emailError = ''.obs;
  Rx<String?> usernameError = ''.obs;
  Rx<String?> passwordError = ''.obs;
  Rx<String?> repeatPasswordError = ''.obs;
  RxBool passwordsMatch = false.obs;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController repeatPasswordController = TextEditingController();

  @override
  void onInit() {
    repeatPasswordController.addListener(checkPasswordsMatch);
    super.onInit();
  }

  void changeLoading() => loading.value = !loading.value;

  void togglePasswordVisibility() =>
      isPasswordVisible.value = !isPasswordVisible.value;

  void toggleRepeatPasswordVisibility() =>
      isRepeatPasswordVisible.value = !isRepeatPasswordVisible.value;

  void checkPasswordsMatch() {
    if (passwordController.text == repeatPasswordController.text &&
        passwordController.text.isNotEmpty) {
      passwordsMatch.value = true;
      repeatPasswordError.value = '';
    } else {
      passwordsMatch.value = false;
      repeatPasswordError.value = 'Passwords do not match';
    }
  }

  bool validatePasswordStructure(String password) {
    final regex = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[\W_]).{8,}$');
    return regex.hasMatch(password);
  }

  bool validateForm() {
    bool isValid = true;

    if (emailController.text.isEmpty) {
      emailError.value = "Please enter email";
      isValid = false;
    } else {
      emailError.value = '';
    }

    if (usernameController.text.isEmpty) {
      usernameError.value = "Please enter username";
      isValid = false;
    } else {
      usernameError.value = '';
    }

    if (passwordController.text.isEmpty) {
      passwordError.value = "Please enter password";
      isValid = false;
    } else if (!validatePasswordStructure(passwordController.text)) {
      passwordError.value =
      "Use uppercase, lowercase, symbol, number (min 8 chars)";
      isValid = false;
    } else {
      passwordError.value = '';
    }

    if (repeatPasswordController.text.isEmpty) {
      repeatPasswordError.value = "Please confirm password";
      isValid = false;
    } else if (repeatPasswordController.text != passwordController.text) {
      repeatPasswordError.value = "Passwords do not match";
      isValid = false;
    }

    return isValid;
  }

  Future<void> register() async {
    if (!validateForm()) return;

    changeLoading();
    try {
      await Future.delayed(Duration(seconds: 2)); // simulate API
      appController.showMessage('Registration successful');
      Get.back(); // Go to login page
    } catch (e) {
      appController.showMessage('Something went wrong');
    } finally {
      changeLoading();
    }
  }
}
