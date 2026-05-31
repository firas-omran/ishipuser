import 'dart:convert';

MemosDetailsResp memosDetailsRespFromJson(String str) =>
    MemosDetailsResp.fromJson(json.decode(str));

String memosDetailsRespToJson(MemosDetailsResp data) =>
    json.encode(data.toJson());

class MemosDetailsResp {
  MemosDetailsResp({
    required this.result,
    required this.isOk,
    required this.message,
  });

  final Result? result;
  final bool? isOk;
  final Message? message;

  MemosDetailsResp copyWith({
    Result? result,
    bool? isOk,
    Message? message,
  }) {
    return MemosDetailsResp(
      result: result ?? this.result,
      isOk: isOk ?? this.isOk,
      message: message ?? this.message,
    );
  }

  factory MemosDetailsResp.fromJson(Map<String, dynamic> json) {
    return MemosDetailsResp(
      result: json["result"] == null ? null : Result.fromJson(json["result"]),
      isOk: json["isOk"],
      message:
          json["message"] == null ? null : Message.fromJson(json["message"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "result": result?.toJson(),
        "isOk": isOk,
        "message": message?.toJson(),
      };

  @override
  String toString() {
    return "$result, $isOk, $message, ";
  }
}

class Message {
  Message({
    required this.type,
    required this.code,
    required this.content,
  });

  final String? type;
  final int? code;
  final String? content;

  Message copyWith({
    String? type,
    int? code,
    String? content,
  }) {
    return Message(
      type: type ?? this.type,
      code: code ?? this.code,
      content: content ?? this.content,
    );
  }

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

  Result copyWith({
    int? id,
    String? type,
    String? subject,
    String? body,
    String? color,
    DateTime? startDate,
    DateTime? endDate,
    DateTime? showStartDate,
    DateTime? showEndDate,
    ShowOption? showOption,
    String? status,
    DateTime? createDate,
    List<dynamic>? docs,
  }) {
    return Result(
      id: id ?? this.id,
      type: type ?? this.type,
      subject: subject ?? this.subject,
      body: body ?? this.body,
      color: color ?? this.color,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      showStartDate: showStartDate ?? this.showStartDate,
      showEndDate: showEndDate ?? this.showEndDate,
      showOption: showOption ?? this.showOption,
      status: status ?? this.status,
      createDate: createDate ?? this.createDate,
      docs: docs ?? this.docs,
    );
  }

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

  ShowOption copyWith({
    int? id,
    String? value,
    String? color,
  }) {
    return ShowOption(
      id: id ?? this.id,
      value: value ?? this.value,
      color: color ?? this.color,
    );
  }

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
