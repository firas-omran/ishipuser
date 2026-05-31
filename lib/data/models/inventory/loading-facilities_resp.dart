import 'dart:convert';

LoadingFacilitiesResp loadingFacilitiesRespFromJson(String str) =>
    LoadingFacilitiesResp.fromJson(json.decode(str));

String loadingFacilitiesRespToJson(LoadingFacilitiesResp data) =>
    json.encode(data.toJson());

class LoadingFacilitiesResp {
  LoadingFacilitiesResp({
    required this.result,
    required this.isOk,
    this.message,
  });

  final List<Result> result;
  final bool? isOk;
  Message? message;

  factory LoadingFacilitiesResp.fromJson(Map<String, dynamic> json) {
    return LoadingFacilitiesResp(
      result: json["result"] == null
          ? []
          : List<Result>.from(json["result"]!.map((x) => Result.fromJson(x))),
      isOk: json["isOk"],
      message:
          json['message'] != null ? Message?.fromJson(json['message']) : null,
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
  Result({required this.id, required this.value});

  final int? id;
  final String? value;

  factory Result.fromJson(Map<String, dynamic> json) {
    return Result(
      id: json["id"],
      value: json["value"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "value": value,
      };

  @override
  String toString() {
    return "$id, $value";
  }
}
