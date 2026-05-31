import '../data/models/auth/Login_resp.dart';
import '../res/constants.dart';
import 'app_storage.dart';

class UserManager {
  late String? token;
  late String? auth_token;
  late String? firstName;
  late String? lastName;
  late String? imageUser;

  UserManager();

  setFromLogIn(LoginResp res) {
    this.token = res.result!.token;
    this.firstName = res.result!.profile!.firstName;
    this.lastName = res.result!.profile!.lastName;
    this.imageUser = res.result!.profile!.image;

    appStorage.putString(Constants.tokenKey, this.token!);
    appStorage.putString(Constants.firstNameKey, this.firstName ?? "");
    appStorage.putString(Constants.lastNameKey, this.lastName ?? "");
    appStorage.putString(Constants.imageUserKey, this.imageUser ?? "");
  }

  bool get hasToken => this.token != null;

  init() {
    this.token = appStorage.getString(Constants.tokenKey);
    this.firstName = appStorage.getString(Constants.firstNameKey);
    this.lastName = appStorage.getString(Constants.lastNameKey);
    this.imageUser = appStorage.getString(Constants.imageUserKey);
  }

  clear() {
    this.token =
        this.firstName = this.lastName = this.lastName = this.imageUser = null;
  }
}
