import 'dart:convert';

Message messageFromJson(String str) => Message.fromJson(json.decode(str));

String messageToJson(Message data) => json.encode(data.toJson());

class Message {
  String? type;
  int? code;
  String? content;

  Message({this.type, this.code, this.content});

  Message.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    code = json['code'];
    content = json['content'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['type'] = type;
    data['code'] = code;
    data['content'] = content;
    return data;
  }
}

Profile profileFromJson(String str) => Profile.fromJson(json.decode(str));

String profileToJson(Profile data) => json.encode(data.toJson());

class Profile {
  int? id;
  String? firstName;
  String? lastName;
  String? phone;
  String? email;
  String? image;
  String? address;

  Profile(
      {this.id,
      this.firstName,
      this.lastName,
      this.phone,
      this.email,
      this.image,
      this.address});

  Profile.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    phone = json['phone'];
    email = json['email'];
    image = json['image'];
    address = json['address'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['phone'] = phone;
    data['email'] = email;
    data['image'] = image;
    data['address'] = address;
    return data;
  }
}

Result resultFromJson(String str) => Result.fromJson(json.decode(str));

String resultToJson(Result data) => json.encode(data.toJson());

class Result {
  int? resultCode;
  String? resultText;
  String? token;
  Profile? profile;

  Result({this.resultCode, this.resultText, this.token, this.profile});

  Result.fromJson(Map<String, dynamic> json) {
    resultCode = json['resultCode'];
    resultText = json['resultText'];
    token = json['token'];
    profile =
        json['profile'] != null ? Profile?.fromJson(json['profile']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['resultCode'] = resultCode;
    data['resultText'] = resultText;
    data['token'] = token;
    data['profile'] = profile!.toJson();
    return data;
  }
}

LoginResp loginRespFromJson(String str) => LoginResp.fromJson(json.decode(str));

String loginRespToJson(LoginResp data) => json.encode(data.toJson());

class LoginResp {
  Result? result;
  bool? isOk;
  Message? message;

  LoginResp({this.result, this.isOk, this.message});

  LoginResp.fromJson(Map<String, dynamic> json) {
    result = json['result'] != null ? Result?.fromJson(json['result']) : null;
    isOk = json['isOk'];
    message =
        json['message'] != null ? Message?.fromJson(json['message']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['result'] = result!.toJson();
    data['isOk'] = isOk;
    data['message'] = message!.toJson();
    return data;
  }
}
