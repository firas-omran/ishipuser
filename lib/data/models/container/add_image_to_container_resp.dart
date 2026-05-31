import 'dart:convert';

AddImageToContainerResp addImageToContainerRespFromJson(String str) =>
    AddImageToContainerResp.fromJson(json.decode(str));

String addImageToContainerRespToJson(AddImageToContainerResp data) =>
    json.encode(data.toJson());

class AddImageToContainerResp {
  AddImageToContainerResp({
    required this.isOk,
    this.message,
  });

  final bool? isOk;
  Message? message;

  factory AddImageToContainerResp.fromJson(Map<String, dynamic> json) {
    return AddImageToContainerResp(
      isOk: json["isOk"],
      message:
          json['message'] != null ? Message?.fromJson(json['message']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
        "isOk": isOk,
        "message": message!.toJson(),
      };

  @override
  String toString() {
    return " $isOk ";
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
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['type'] = type;
    data['code'] = code;
    data['content'] = content;
    return data;
  }
}
