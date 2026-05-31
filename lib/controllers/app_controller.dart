import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ishipuserapp/controllers/user_manager.dart';

import '../res/app_colors.dart';
import '../res/constants.dart';
import 'app_configuration.dart';
import 'app_storage.dart';

AppController appController = Get.find();

class AppController extends GetxService {
  String baseURL = AppConfigurations.BaseUrl;
  String filesUrl = '';
  static int idNotification = 0;
  String? deviceId;

  UserManager userManager = UserManager();

  // locale
  RxString _locale = 'en'.obs;

  String get locale => this._locale.value;

  set locale(value) => this._locale.value = value ?? 'en';

  bool get isEnglish => locale.compareTo('en') == 0;

  bool get isArabic => locale.compareTo('ar') == 0;

  // theme
  RxString _theme = 'dark'.obs;

  String get theme => this._theme.value;

  set theme(value) => this._theme.value = value ?? 'dark';

  bool get isDarkMode => locale.compareTo('dark') == 1;

  bool get isLightMode => locale.compareTo('light ') == 1;

  RxBool _connectivity = false.obs;

  bool get connectivity => this._connectivity.value;

  set connectivity(value) => this._connectivity.value = value;

  @override
  void onInit() {
    super.onInit();
  }

  bool close = false;
  static const int closeTime = 2000;

  Future loadUserData() async {
    await AppStorage.init();
    if (appStorage.hasKey(Constants.localeKey)) {
      this.locale = appStorage.getString(Constants.localeKey);
    }

    //TODO: read device locale
    if (this.locale.compareTo(Get.locale?.languageCode ?? 'en') == 0) {
      Get.updateLocale(Locale(this.locale));
      await setLocale(Locale(this.locale));
    }
    userManager.init();
  }

  setLocale(Locale locale) async {
    this.locale = locale.languageCode;
    Get.updateLocale(Locale(this.locale));
    //await S.load(locale);
    appStorage.putString(Constants.localeKey, locale.languageCode);
  }

  showMessage(String message) {
    Get.showSnackbar(
      GetSnackBar(
        //title: 'Error',
        snackPosition: SnackPosition.BOTTOM,
        duration: 1.seconds,
        margin: EdgeInsets.all(8.0),
        backgroundColor: Colors.white.withOpacity(0.9),
        borderColor: AppColors.primaryColor,
        snackStyle: SnackStyle.FLOATING,
        messageText: Text(
          message.tr,
          style: TextStyle(color: AppColors.primaryColor),
        ),
        borderRadius: 5.0,
        isDismissible: true,
      ),
    );
  }

  Future<void> logout() async {
    await appStorage.clear();
    userManager.clear();
  }
}
