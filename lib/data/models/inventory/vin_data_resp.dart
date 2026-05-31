import 'dart:convert';

VinDataResp vinDataRespFromJson(String str) =>
    VinDataResp.fromJson(json.decode(str));

String vinDataRespToJson(VinDataResp data) => json.encode(data.toJson());

class VinDataResp {
  Result? result;
  bool? isOk;
  Message? message;
  int? vinWithCarExists;
  int? vinWithNoCarExists;
  InventoryData? inventoryData;

  VinDataResp(
      {this.result,
      this.isOk,
      this.message,
      this.vinWithCarExists,
      this.vinWithNoCarExists,
      this.inventoryData});

  VinDataResp.fromJson(Map<String, dynamic> json) {
    result = json['result'] != null ? Result?.fromJson(json['result']) : null;
    isOk = json['isOk'];
    message =
        json['message'] != null ? Message?.fromJson(json['message']) : null;
    vinWithCarExists = json["vin_with_car_exists"];
    vinWithNoCarExists = json["vin_with_no_car_exists"];
    inventoryData = json["inventory_data"] == null
        ? null
        : InventoryData.fromJson(json["inventory_data"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['result'] = result!.toJson();
    data['isOk'] = isOk;
    data['message'] = message!.toJson();
    data['vin_with_car_exists'] = vinWithCarExists;
    data['vin_with_no_car_exists'] = vinWithNoCarExists;
    data['inventory_data'] = inventoryData!.toJson();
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
  Result({
    required this.vin,
    required this.make,
    required this.model,
    required this.year,
    required this.color,
    required this.gasoline,
    required this.weight,
    required this.value,
  });

  final String? vin;
  final String? make;
  final String? model;
  final String? year;
  final String? color;
  final String? gasoline;
  final String? weight;
  final String? value;

  factory Result.fromJson(Map<String, dynamic> json) {
    return Result(
      vin: json["vin"].toString(),
      make: json["make"].toString(),
      model: json["model"].toString(),
      year: json["year"].toString(),
      color: json["color"].toString(),
      gasoline: json["gasoline"].toString(),
      weight: json["weight"].toString(),
      value: json["value"].toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        "vin": vin,
        "make": make,
        "model": model,
        "year": year,
        "color": color,
        "gasoline": gasoline,
        "weight": weight,
        "value": value,
      };

  @override
  String toString() {
    return "$vin,$make,$model,$year,$color,$gasoline,$weight,$value";
  }
}

class InventoryData {
  InventoryData({
    required this.vin,
    required this.make,
    required this.model,
    required this.year,
    required this.color,
    required this.weight,
    required this.value,
    required this.title,
    required this.charger,
    required this.keyIncluded,
    required this.keysNum,
    required this.sdCard,
    required this.titleNumber,
    required this.titleState,
    required this.titleReceiveDate,
  });

  final String? vin;
  final String? make;
  final String? model;
  final String? year;
  final String? color;
  final int? weight;
  final String? value;
  final String? title;
  final String? charger;
  final String? keyIncluded;
  final int? keysNum;
  final String? sdCard;
  final String? titleNumber;
  final String? titleState;
  final String? titleReceiveDate;

  factory InventoryData.fromJson(Map<String, dynamic> json) {
    return InventoryData(
      vin: json["vin"],
      make: json["make"],
      model: json["model"],
      year: json["year"],
      color: json["color"],
      weight: json["weight"],
      value: json["value"],
      title: json["title"],
      charger: json["charger"],
      keyIncluded: json["key_included"],
      keysNum: json["keys_num"],
      sdCard: json["sd_card"],
      titleNumber: json["title_number"],
      titleState: json["title_state"],
      titleReceiveDate: json["title_receive_date"],
    );
  }

  Map<String, dynamic> toJson() => {
        "vin": vin,
        "make": make,
        "model": model,
        "year": year,
        "color": color,
        "weight": weight,
        "value": value,
        "title": title,
        "charger": charger,
        "key_included": keyIncluded,
        "keys_num": keysNum,
        "sd_card": sdCard,
        "title_number": titleNumber,
        "title_state": titleState,
        "title_receive_date": titleReceiveDate,
      };

  @override
  String toString() {
    return "$vin, $make, $model, $year, $color, $weight, $value, $title, $charger, $keyIncluded, $keysNum, $sdCard, $titleNumber, $titleState, $titleReceiveDate, ";
  }
}
