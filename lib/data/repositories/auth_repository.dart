import 'package:get/get.dart';

import '../../api/api_admin.dart';
import '../../api/error_handler.dart';
import '../models/auth/Login_resp.dart';
import '../models/auth/logout_resp.dart';

AuthRepository authRepository = Get.find();

class AuthRepository extends GetxService {
  AuthRepository();

  Future<LoginResp?> login(String email, String password) async {
    final String path = 'auth/login';
    LoginResp? loginResponse;

    try {
      loginResponse = await apiAdmin.invokeApi<LoginResp>(
        path,
        requestType: HttpRequestType.post,
        body: {
          'email': email,
          'password': password,
        },
        /*
        headers: {
          'Content-Type': 'application/json',
          'bearerAuth': token,
        },
        */
        headers: apiAdmin.head()..remove('Authorization'),
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return loginResponse;
  }

  Future<LogoutResp?> logout(token) async {
    final String path = 'auth/log-out';
    LogoutResp? logoutResponse;
    try {
      logoutResponse = await apiAdmin.invokeApi<LogoutResp>(
        path,
        requestType: HttpRequestType.post,
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return logoutResponse;
  }
}
