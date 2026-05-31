import 'dart:convert';

LogoutResp logoutRespFromJson(String str) =>
    LogoutResp.fromJson(json.decode(str));

String logoutRespToJson(LogoutResp data) => json.encode(data.toJson());

class LogoutResp {
  bool? isOk;
  Message? message;

  LogoutResp({this.isOk, this.message});

  LogoutResp.fromJson(Map<String, dynamic> json) {
    isOk = json['isOk'];
    message =
        json['message'] != null ? new Message.fromJson(json['message']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['isOk'] = this.isOk;
    if (this.message != null) {
      data['message'] = this.message!.toJson();
    }
    return data;
  }
}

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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['type'] = this.type;
    data['code'] = this.code;
    data['content'] = this.content;
    return data;
  }
}
