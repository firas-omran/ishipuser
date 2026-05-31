import 'dart:convert';

CustomerResp customerRespFromJson(String str) =>
    CustomerResp.fromJson(json.decode(str));

String customerRespToJson(CustomerResp data) => json.encode(data.toJson());

class CustomerResp {
  CustomerResp({
    required this.result,
    this.isOk,
    this.message,
  });

  final List<Result> result;
  final bool? isOk;
  Message? message;

  factory CustomerResp.fromJson(List<dynamic> json) {
    return CustomerResp(
      result: json == null
          ? []
          : List<Result>.from(json!.map((x) => Result.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "result": result.map((x) => x?.toJson()).toList(),
        "isOk": isOk,
        "message": message!.toJson(),
      };

  @override
  String toString() {
    return "$result, $isOk ";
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

Result resultFromJson(String str) => Result.fromJson(json.decode(str));

String resultToJson(Result data) => json.encode(data.toJson());

class Result {
  Result({required this.id, required this.text});

  final int? id;
  final String? text;

  factory Result.fromJson(Map<String, dynamic> json) {
    return Result(
      id: json["id"],
      text: json["text"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "text": text,
      };

  @override
  String toString() {
    return "$id, $text";
  }
}
