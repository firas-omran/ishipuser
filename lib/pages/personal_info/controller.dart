import 'package:get/get.dart';
import 'package:ishipuserapp/data/repositories/personal_info_repository.dart';

import '../../api/error_handler.dart';
import '../../controllers/app_controller.dart';
import '../../data/models/personal_info/personal_info_resp.dart';

class PersonalInfoPageController extends GetxController {
  RxBool loading = true.obs;
  PersonalInfo? personalInfoResponse;

  @override
  void onInit() {
    super.onInit();
    loading.value = true;
    fetchProfile();
  }

  void changeLoading() {
    loading.value = !loading.value;
  }

  // Fetch profile from the API
  Future<void> fetchProfile() async {
    try {
      //changeLoading();
      personalInfoResponse = await personalInfoRepository
          .getPersonalInfo(appController.userManager.token);
    } catch (e) {
      Get.back();
      print(e.toString());
      ErrorHandler(exception: e).handlelError();
    } finally {
      changeLoading(); // Hide loading spinner
    }
  }
}
