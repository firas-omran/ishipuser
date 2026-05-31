import 'dart:convert';

InventoryCreateResp inventoryCreateRespFromJson(String str) =>
    InventoryCreateResp.fromJson(json.decode(str));

String inventoryCreateRespToJson(InventoryCreateResp data) =>
    json.encode(data.toJson());

class InventoryCreateResp {
  Result? result;
  bool? isOk;
  Message? message;
  String? error;

  InventoryCreateResp({this.result, this.isOk, this.message, this.error});

  InventoryCreateResp.fromJson(Map<String, dynamic> json) {
    result =
        json['result'] != null ? new Result.fromJson(json['result']) : null;
    isOk = json['isOk'];
    message =
        json['message'] != null ? new Message.fromJson(json['message']) : null;
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.result != null) {
      data['result'] = this.result!.toJson();
    }
    data['isOk'] = this.isOk;
    if (this.message != null) {
      data['message'] = this.message!.toJson();
    }

    data['error'] = this.error;
    return data;
  }
}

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

Result resultFromJson(String str) => Result.fromJson(json.decode(str));

String resultToJson(Result data) => json.encode(data.toJson());

class Result {
  Result({
    required this.id,
    required this.executedDate,
    required this.warehouseId,
    required this.userId,
    required this.consigneeId,
    required this.consolidation,
    required this.masterShipperId,
    required this.dispatchedByIship,
    required this.commodityId,
    required this.portOfOriginId,
    required this.portOfDestinationId,
    required this.auctionId,
    required this.status,
    required this.type,
    required this.engineType,
    required this.vin,
    required this.year,
    required this.make,
    required this.model,
    required this.color,
    required this.weight,
    required this.weightInLbs,
    required this.volume,
    required this.title,
    required this.titleNum,
    required this.titleStateId,
    required this.titleDate,
    required this.titleOrderId,
    required this.selfPropelled,
    required this.keysIncluded,
    required this.keysNum,
    required this.value,
    required this.notes,
    required this.cost,
    required this.customerCost,
    required this.storageCost,
    required this.ishipFees,
    required this.otherCost,
    required this.postToInlandFrieght,
    required this.inlandCarrierId,
    required this.pickupLocationId,
    required this.dropoffId,
    required this.checkPriceId,
    required this.buyer,
    required this.lotNum,
    required this.estimatedPickup,
    required this.estimatedDropoff,
    required this.actualPickup,
    required this.actualDropoff,
    required this.googleLink,
    required this.isArchived,
    required this.createDate,
    required this.mainImage,
    required this.lastUpdateDate,
  });

  final int? id;
  final DateTime? executedDate;
  final String? warehouseId;
  final String? userId;
  final dynamic consigneeId;
  final dynamic consolidation;
  final dynamic masterShipperId;
  final dynamic dispatchedByIship;
  final int? commodityId;
  final int? portOfOriginId;
  final dynamic portOfDestinationId;
  final dynamic auctionId;
  final int? status;
  final int? type;
  final String? engineType;
  final String? vin;
  final String? year;
  final String? make;
  final String? model;
  final String? color;
  final dynamic weight;
  final dynamic weightInLbs;
  final dynamic volume;
  final String? title;
  final dynamic titleNum;
  final dynamic titleStateId;
  final dynamic titleDate;
  final dynamic titleOrderId;
  final String? selfPropelled;
  final String? keysIncluded;
  final int? keysNum;
  final dynamic value;
  final String? notes;
  final dynamic cost;
  final dynamic customerCost;
  final dynamic storageCost;
  final dynamic ishipFees;
  final dynamic otherCost;
  final dynamic postToInlandFrieght;
  final dynamic inlandCarrierId;
  final dynamic pickupLocationId;
  final dynamic dropoffId;
  final dynamic checkPriceId;
  final dynamic buyer;
  final dynamic lotNum;
  final dynamic estimatedPickup;
  final dynamic estimatedDropoff;
  final dynamic actualPickup;
  final dynamic actualDropoff;
  final dynamic googleLink;
  final dynamic isArchived;
  final DateTime? createDate;
  final dynamic mainImage;
  final dynamic lastUpdateDate;

  factory Result.fromJson(Map<String, dynamic> json) {
    return Result(
      id: json["id"],
      executedDate: DateTime.tryParse(json["executed_date"] ?? ""),
      warehouseId: json["warehouse_id"],
      userId: json["user_id"],
      consigneeId: json["consignee_id"],
      consolidation: json["consolidation"],
      masterShipperId: json["master_shipper_id"],
      dispatchedByIship: json["dispatched_by_iship"],
      commodityId: json["commodity_id"],
      portOfOriginId: json["port_of_origin_id"],
      portOfDestinationId: json["port_of_destination_id"],
      auctionId: json["auction_id"],
      status: json["status"],
      type: json["type"],
      engineType: json["engine_type"],
      vin: json["vin"],
      year: json["year"],
      make: json["make"],
      model: json["model"],
      color: json["color"],
      weight: json["weight"],
      weightInLbs: json["weight_in_lbs"],
      volume: json["volume"],
      title: json["title"],
      titleNum: json["title_num"],
      titleStateId: json["title_state_id"],
      titleDate: json["title_date"],
      titleOrderId: json["title_order_id"],
      selfPropelled: json["self_propelled"],
      keysIncluded: json["keys_included"],
      keysNum: json["keys_num"],
      value: json["value"],
      notes: json["notes"],
      cost: json["cost"],
      customerCost: json["customer_cost"],
      storageCost: json["storage_cost"],
      ishipFees: json["iship_fees"],
      otherCost: json["other_cost"],
      postToInlandFrieght: json["post_to_inland_frieght"],
      inlandCarrierId: json["inland_carrier_id"],
      pickupLocationId: json["pickup_location_id"],
      dropoffId: json["dropoff_id"],
      checkPriceId: json["check_price_id"],
      buyer: json["buyer"],
      lotNum: json["lot_num"],
      estimatedPickup: json["estimated_pickup"],
      estimatedDropoff: json["estimated_dropoff"],
      actualPickup: json["actual_pickup"],
      actualDropoff: json["actual_dropoff"],
      googleLink: json["google_link"],
      isArchived: json["is_archived"],
      createDate: DateTime.tryParse(json["create_date"] ?? ""),
      mainImage: json["main_image"],
      lastUpdateDate: json["last_update_date"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "executed_date": executedDate?.toIso8601String(),
        "warehouse_id": warehouseId,
        "user_id": userId,
        "consignee_id": consigneeId,
        "consolidation": consolidation,
        "master_shipper_id": masterShipperId,
        "dispatched_by_iship": dispatchedByIship,
        "commodity_id": commodityId,
        "port_of_origin_id": portOfOriginId,
        "port_of_destination_id": portOfDestinationId,
        "auction_id": auctionId,
        "status": status,
        "type": type,
        "engine_type": engineType,
        "vin": vin,
        "year": year,
        "make": make,
        "model": model,
        "color": color,
        "weight": weight,
        "weight_in_lbs": weightInLbs,
        "volume": volume,
        "title": title,
        "title_num": titleNum,
        "title_state_id": titleStateId,
        "title_date": titleDate,
        "title_order_id": titleOrderId,
        "self_propelled": selfPropelled,
        "keys_included": keysIncluded,
        "keys_num": keysNum,
        "value": value,
        "notes": notes,
        "cost": cost,
        "customer_cost": customerCost,
        "storage_cost": storageCost,
        "iship_fees": ishipFees,
        "other_cost": otherCost,
        "post_to_inland_frieght": postToInlandFrieght,
        "inland_carrier_id": inlandCarrierId,
        "pickup_location_id": pickupLocationId,
        "dropoff_id": dropoffId,
        "check_price_id": checkPriceId,
        "buyer": buyer,
        "lot_num": lotNum,
        "estimated_pickup": estimatedPickup,
        "estimated_dropoff": estimatedDropoff,
        "actual_pickup": actualPickup,
        "actual_dropoff": actualDropoff,
        "google_link": googleLink,
        "is_archived": isArchived,
        "create_date": createDate?.toIso8601String(),
        "main_image": mainImage,
        "last_update_date": lastUpdateDate,
      };

  @override
  String toString() {
    return "$id, $executedDate, $warehouseId, $userId, $consigneeId, $consolidation, $masterShipperId, $dispatchedByIship, $commodityId, $portOfOriginId, $portOfDestinationId, $auctionId, $status, $type, $engineType, $vin, $year, $make, $model, $color, $weight, $weightInLbs, $volume, $title, $titleNum, $titleStateId, $titleDate, $titleOrderId, $selfPropelled, $keysIncluded, $keysNum, $value, $notes, $cost, $customerCost, $storageCost, $ishipFees, $otherCost, $postToInlandFrieght, $inlandCarrierId, $pickupLocationId, $dropoffId, $checkPriceId, $buyer, $lotNum, $estimatedPickup, $estimatedDropoff, $actualPickup, $actualDropoff, $googleLink, $isArchived, $createDate, $mainImage, $lastUpdateDate, ";
  }
}

Bos bosFromJson(String str) => Bos.fromJson(json.decode(str));

String bosToJson(Bos data) => json.encode(data.toJson());

class Bos {
  Bos({
    required this.id,
    required this.value,
  });

  final int? id;
  final String? value;

  factory Bos.fromJson(Map<String, dynamic> json) {
    return Bos(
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
    return "$id, $value, ";
  }
}

Container containerFromJson(String str) => Container.fromJson(json.decode(str));

String containerToJson(Container data) => json.encode(data.toJson());

class Container {
  Container({
    required this.id,
    required this.portOfLoading,
    required this.bookingNum,
    required this.containerNum,
    required this.sealNum,
    required this.ssLine,
    required this.destination,
    required this.epd,
    required this.cutOff,
    required this.etd,
    required this.eta,
    required this.consingee,
    required this.status,
    required this.inventories,
    required this.images,
  });

  final int? id;
  final Bos? portOfLoading;
  final String? bookingNum;
  final String? containerNum;
  final String? sealNum;
  final String? ssLine;
  final Bos? destination;
  final String? epd;
  final String? cutOff;
  final String? etd;
  final String? eta;
  final Bos? consingee;
  final Bos? status;
  final List<dynamic> inventories;
  final List<Image> images;

  factory Container.fromJson(Map<String, dynamic> json) {
    return Container(
      id: json["id"],
      portOfLoading: json["portOfLoading"] == null
          ? null
          : Bos.fromJson(json["portOfLoading"]),
      bookingNum: json["bookingNum"],
      containerNum: json["containerNum"],
      sealNum: json["sealNum"],
      ssLine: json["ssLine"],
      destination: json["destination"] == null
          ? null
          : Bos.fromJson(json["destination"]),
      epd: json["epd"],
      cutOff: json["cutOff"],
      etd: json["etd"],
      eta: json["eta"],
      consingee:
          json["consingee"] == null ? null : Bos.fromJson(json["consingee"]),
      status: json["status"] == null ? null : Bos.fromJson(json["status"]),
      inventories: json["inventories"] == null
          ? []
          : List<dynamic>.from(json["inventories"]!.map((x) => x)),
      images: json["images"] == null
          ? []
          : List<Image>.from(json["images"]!.map((x) => Image.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "portOfLoading": portOfLoading?.toJson(),
        "bookingNum": bookingNum,
        "containerNum": containerNum,
        "sealNum": sealNum,
        "ssLine": ssLine,
        "destination": destination?.toJson(),
        "epd": epd,
        "cutOff": cutOff,
        "etd": etd,
        "eta": eta,
        "consingee": consingee?.toJson(),
        "status": status?.toJson(),
        "inventories": inventories.map((x) => x).toList(),
        "images": images.map((x) => x?.toJson()).toList(),
      };

  @override
  String toString() {
    return "$id, $portOfLoading, $bookingNum, $containerNum, $sealNum, $ssLine, $destination, $epd, $cutOff, $etd, $eta, $consingee, $status, $inventories, $images, ";
  }
}

Image imageFromJson(String str) => Image.fromJson(json.decode(str));

String imageToJson(Image data) => json.encode(data.toJson());

class Image {
  Image({
    required this.id,
    required this.url,
  });

  final int? id;
  final String? url;

  factory Image.fromJson(Map<String, dynamic> json) {
    return Image(
      id: json["id"],
      url: json["url"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "url": url,
      };

  @override
  String toString() {
    return "$id, $url, ";
  }
}

Customer customerFromJson(String str) => Customer.fromJson(json.decode(str));

String customerToJson(Customer data) => json.encode(data.toJson());

class Customer {
  Customer({
    required this.id,
    required this.fullname,
  });

  final int? id;
  final String? fullname;

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: json["id"],
      fullname: json["fullname"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "fullname": fullname,
      };

  @override
  String toString() {
    return "$id, $fullname, ";
  }
}

Title titleFromJson(String str) => Title.fromJson(json.decode(str));

String titleToJson(Title data) => json.encode(data.toJson());

class Title {
  Title({
    required this.title,
    required this.titleShipper,
    required this.titleNumber,
    required this.titleState,
    required this.titleScan,
    required this.titleReceiveDate,
    required this.titleReceiveTrackingNumber,
  });

  final Bos? title;
  final Bos? titleShipper;
  final String? titleNumber;
  final Bos? titleState;
  final String? titleScan;
  final String? titleReceiveDate;
  final String? titleReceiveTrackingNumber;

  factory Title.fromJson(Map<String, dynamic> json) {
    return Title(
      title: json["title"] == null ? null : Bos.fromJson(json["title"]),
      titleShipper: json["title_shipper"] == null
          ? null
          : Bos.fromJson(json["title_shipper"]),
      titleNumber: json["title_number"],
      titleState: json["title_state"] == null
          ? null
          : Bos.fromJson(json["title_state"]),
      titleScan: json["title_scan"],
      titleReceiveDate: json["title_receive_date"],
      titleReceiveTrackingNumber: json["title_receive_tracking_number"],
    );
  }

  Map<String, dynamic> toJson() => {
        "title": title?.toJson(),
        "title_shipper": titleShipper?.toJson(),
        "title_number": titleNumber,
        "title_state": titleState?.toJson(),
        "title_scan": titleScan,
        "title_receive_date": titleReceiveDate,
        "title_receive_tracking_number": titleReceiveTrackingNumber,
      };

  @override
  String toString() {
    return "$title, $titleShipper, $titleNumber, $titleState, $titleScan, $titleReceiveDate, $titleReceiveTrackingNumber, ";
  }
}
