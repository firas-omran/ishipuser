import 'dart:convert';

DeleteImageContainerResp deleteImageContainerRespFromJson(String str) =>
    DeleteImageContainerResp.fromJson(json.decode(str));

String deleteImageContainerRespToJson(DeleteImageContainerResp data) =>
    json.encode(data.toJson());

class DeleteImageContainerResp {
  DeleteImageContainerResp({
    required this.result,
    required this.isOk,
    this.message,
    this.error,
    this.success,
  });

  final List<Result> result;
  final bool? isOk;
  Message? message;
  String? error;
  String? success;

  factory DeleteImageContainerResp.fromJson(Map<String, dynamic> json) {
    return DeleteImageContainerResp(
      result: json["result"] == null
          ? []
          : List<Result>.from(json["result"]!.map((x) => Result.fromJson(x))),
      isOk: json["isOk"],
      message:
          json['message'] != null ? Message?.fromJson(json['message']) : null,
      error: json["error"],
      success: json["success"],
    );
  }

  Map<String, dynamic> toJson() => {
        "result": result.map((x) => x?.toJson()).toList(),
        "isOk": isOk,
        "message": message!.toJson(),
        "error": error,
        "success": success,
      };

  @override
  String toString() {
    return "$result, $isOk , $message , $error , $success ";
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
  Result({required this.id, required this.title});

  final String? id;
  final String? title;

  factory Result.fromJson(Map<String, dynamic> json) {
    return Result(
      id: json["id"],
      title: json["title"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
      };

  @override
  String toString() {
    return "$id, $title";
  }
}
