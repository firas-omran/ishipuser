import 'dart:convert';

MemosResp memosRespFromJson(String str) => MemosResp.fromJson(json.decode(str));

String memosRespToJson(MemosResp data) => json.encode(data.toJson());

class MemosResp {
  MemosResp({
    required this.result,
    required this.isOk,
    required this.message,
  });

  final List<Result> result;
  final bool? isOk;
  final Message? message;

  factory MemosResp.fromJson(Map<String, dynamic> json) {
    return MemosResp(
      result: json["result"] == null
          ? []
          : List<Result>.from(json["result"]!.map((x) => Result.fromJson(x))),
      isOk: json["isOk"],
      message:
          json["message"] == null ? null : Message.fromJson(json["message"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "result": result.map((x) => x?.toJson()).toList(),
        "isOk": isOk,
        "message": message?.toJson(),
      };

  @override
  String toString() {
    return "$result, $isOk, $message, ";
  }
}

Message messageRespFromJson(String str) => Message.fromJson(json.decode(str));

String messageRespToJson(Message data) => json.encode(data.toJson());

class Message {
  Message({
    required this.type,
    required this.code,
    required this.content,
  });

  final String? type;
  final int? code;
  final String? content;

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      type: json["type"],
      code: json["code"],
      content: json["content"],
    );
  }

  Map<String, dynamic> toJson() => {
        "type": type,
        "code": code,
        "content": content,
      };

  @override
  String toString() {
    return "$type, $code, $content, ";
  }
}

Result resultRespFromJson(String str) => Result.fromJson(json.decode(str));

String resultRespToJson(Result data) => json.encode(data.toJson());

class Result {
  Result({
    required this.id,
    required this.type,
    required this.subject,
    required this.body,
    required this.color,
    required this.startDate,
    required this.endDate,
    required this.showStartDate,
    required this.showEndDate,
    required this.showOption,
    required this.status,
    required this.createDate,
    required this.docs,
  });

  final int? id;
  final String? type;
  final String? subject;
  final String? body;
  final String? color;
  final DateTime? startDate;
  final DateTime? endDate;
  final DateTime? showStartDate;
  final DateTime? showEndDate;
  final ShowOption? showOption;
  final String? status;
  final DateTime? createDate;
  final List<dynamic> docs;

  factory Result.fromJson(Map<String, dynamic> json) {
    return Result(
      id: json["id"],
      type: json["type"],
      subject: json["subject"],
      body: json["body"],
      color: json["color"],
      startDate: DateTime.tryParse(json["start_date"] ?? ""),
      endDate: DateTime.tryParse(json["end_date"] ?? ""),
      showStartDate: DateTime.tryParse(json["show_start_date"] ?? ""),
      showEndDate: DateTime.tryParse(json["show_end_date"] ?? ""),
      showOption: json["show_option"] == null
          ? null
          : ShowOption.fromJson(json["show_option"]),
      status: json["status"],
      createDate: DateTime.tryParse(json["create_date"] ?? ""),
      docs: json["docs"] == null
          ? []
          : List<dynamic>.from(json["docs"]!.map((x) => x)),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "type": type,
        "subject": subject,
        "body": body,
        "color": color,
        "start_date": startDate?.toIso8601String(),
        "end_date": endDate?.toIso8601String(),
        "show_start_date": showStartDate?.toIso8601String(),
        "show_end_date": showEndDate?.toIso8601String(),
        "show_option": showOption?.toJson(),
        "status": status,
        "create_date": createDate?.toIso8601String(),
        "docs": docs.map((x) => x).toList(),
      };

  @override
  String toString() {
    return "$id, $type, $subject, $body, $color, $startDate, $endDate, $showStartDate, $showEndDate, $showOption, $status, $createDate, $docs, ";
  }
}

class ShowOption {
  ShowOption({
    required this.id,
    required this.value,
    required this.color,
  });

  final int? id;
  final String? value;
  final String? color;

  factory ShowOption.fromJson(Map<String, dynamic> json) {
    return ShowOption(
      id: json["id"],
      value: json["value"],
      color: json["color"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "value": value,
        "color": color,
      };

  @override
  String toString() {
    return "$id, $value, $color, ";
  }
}
