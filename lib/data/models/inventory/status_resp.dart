import 'dart:convert';

StatusCount statusCountRespFromJson(String str) =>
    StatusCount.fromJson(json.decode(str));

String statusCountRespToJson(StatusCount data) => json.encode(data.toJson());

Map<String, StatusCount> statesFromJson(Map<String, dynamic> json) {
  return json.map((key, value) => MapEntry(key, StatusCount.fromJson(value)));
}

class StatusCount {
  StatusCount({
    required this.status,
    required this.count,
    required this.icon,
    required this.color,
    required this.lightColor,
  });

  final String? status;
  final int? count;
  final String? icon;
  final String? color;
  final String? lightColor;

  factory StatusCount.fromJson(Map<String, dynamic> json) {
    return StatusCount(
      status: json["status"],
      count: json["count"],
      icon: json["icon"],
      color: json["color"],
      lightColor: json["light_color"],
    );
  }

  Map<String, dynamic> toJson() => {
        "status": status,
        "count": count,
        "icon": icon,
        "color": color,
        "light_color": lightColor,
      };

  @override
  String toString() {
    return "$status, $count, $icon,$color,$lightColor, ";
  }
}
