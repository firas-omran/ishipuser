import 'package:get/get.dart';

import '../../api/api_admin.dart';
import '../../api/error_handler.dart';
import '../models/personal_info/personal_info_resp.dart';

PersonalInfoRepository personalInfoRepository = Get.find();

class PersonalInfoRepository extends GetxService {
  PersonalInfoRepository();

  Future<PersonalInfo?> getPersonalInfo(token) async {
    final String path = 'auth/admin-profile';
    PersonalInfo? personalInfo;
    try {
      personalInfo = await apiAdmin.invokeApi<PersonalInfo>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/json',
          'bearerAuth': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }

    return personalInfo;
  }
}
