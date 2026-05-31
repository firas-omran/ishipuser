import 'dart:convert';

InventoryResp inventoryRespFromJson(String str) =>
    InventoryResp.fromJson(json.decode(str));

String inventoryRespToJson(InventoryResp data) => json.encode(data.toJson());

class InventoryResp {
  InventoryResp({
    required this.result,
    required this.isOk,
    required this.message,
  });

  final List<Result> result;
  final bool? isOk;
  final Message? message;

  factory InventoryResp.fromJson(Map<String, dynamic> json) {
    return InventoryResp(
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
    required this.executedDate,
    required this.warehouse,
    required this.consignee,
    required this.consolidation,
    required this.masterShipperId,
    required this.dispatchedByIship,
    required this.commodity,
    required this.portOfOriginId,
    required this.portOfDestinationId,
    required this.auction,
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
    required this.titleState,
    required this.titleDate,
    required this.selfPropelled,
    required this.keysIncluded,
    required this.keysNum,
    required this.value,
    required this.notes,
    required this.inlandCarrierId,
    required this.pickupLocationId,
    required this.dropoff,
    required this.buyer,
    required this.lotNum,
    required this.estimatedPickup,
    required this.estimatedDropoff,
    required this.actualPickup,
    required this.actualDropoff,
    required this.googleLink,
    required this.mainImage,
    required this.images,
    required this.docs,
  });

  final int? id;
  final DateTime? executedDate;
  final Dropoff? warehouse;
  final dynamic consignee;
  final Consolidation? consolidation;
  final dynamic masterShipperId;
  final String? dispatchedByIship;
  final Commodity? commodity;
  final PortOfOriginId? portOfOriginId;
  final dynamic portOfDestinationId;
  final dynamic auction;
  final Consolidation? status;
  final Consolidation? type;
  final Consolidation? engineType;
  final String? vin;
  final String? year;
  final String? make;
  final String? model;
  final String? color;
  final double? weight;
  final double? weightInLbs;
  final dynamic volume;
  final int? title;
  final String? titleNum;
  final TitleState? titleState;
  final String? titleDate;
  final int? selfPropelled;
  final int? keysIncluded;
  final int? keysNum;
  final double? value;
  final String? notes;
  final dynamic inlandCarrierId;
  final Dropoff? pickupLocationId;
  final Dropoff? dropoff;
  final String? buyer;
  final String? lotNum;
  final String? estimatedPickup;
  final String? estimatedDropoff;
  final String? actualPickup;
  final String? actualDropoff;
  final String? googleLink;
  final String? mainImage;
  final List<dynamic> images;
  final List<Doc> docs;

  factory Result.fromJson(Map<String, dynamic> json) {
    return Result(
      id: json["id"],
      executedDate: DateTime.tryParse(json["executed_date"] ?? ""),
      warehouse: json["warehouse"] == null
          ? null
          : Dropoff.fromJson(json["warehouse"]),
      consignee: json["consignee"],
      consolidation: json["consolidation"] == null
          ? null
          : Consolidation.fromJson(json["consolidation"]),
      masterShipperId: json["master_shipper_id "],
      dispatchedByIship: json["dispatched_by_iship "],
      commodity: json["commodity "] == null
          ? null
          : Commodity.fromJson(json["commodity "]),
      portOfOriginId: json["port_of_origin_id"] == null
          ? null
          : PortOfOriginId.fromJson(json["port_of_origin_id"]),
      portOfDestinationId: json["port_of_destination_id"],
      auction: json["auction"],
      status: json["status "] == null
          ? null
          : Consolidation.fromJson(json["status "]),
      type: json["type"] == null ? null : Consolidation.fromJson(json["type"]),
      engineType: json["engine_type "] == null
          ? null
          : Consolidation.fromJson(json["engine_type "]),
      vin: json["vin"],
      year: json["year"],
      make: json["make"],
      model: json["model"],
      color: json["color"],
      weight: (json["weight"] as num?)?.toDouble(),
      weightInLbs: (json["weight_in_lbs"] as num?)?.toDouble(),
      volume: json["volume"],
      title: json["title"],
      titleNum: json["title_num"],
      titleState: json["title_state"] == null
          ? null
          : TitleState.fromJson(json["title_state"]),
      titleDate: json["title_date"],
      selfPropelled: json["self_propelled"],
      keysIncluded: json["keys_included"],
      keysNum: json["keys_num"],
      value: (json["value"] as num?)?.toDouble(),
      notes: json["notes"],
      inlandCarrierId: json["inland_carrier_id"],
      pickupLocationId: json["pickup_location_id"] == null
          ? null
          : Dropoff.fromJson(json["pickup_location_id"]),
      dropoff:
          json["dropoff"] == null ? null : Dropoff.fromJson(json["dropoff"]),
      buyer: json["buyer"],
      lotNum: json["lot_num"],
      estimatedPickup: json["estimated_pickup"],
      estimatedDropoff: json["estimated_dropoff"],
      actualPickup: json["actual_pickup"],
      actualDropoff: json["actual_dropoff"],
      googleLink: json["google_link"],
      mainImage: json["main_image"],
      images: json["images"] == null
          ? []
          : List<dynamic>.from(json["images"]!.map((x) => x)),
      docs: json["docs"] == null
          ? []
          : List<Doc>.from(json["docs"]!.map((x) => Doc.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "executed_date": executedDate?.toIso8601String(),
        "warehouse": warehouse?.toJson(),
        "consignee": consignee,
        "consolidation": consolidation?.toJson(),
        "master_shipper_id ": masterShipperId,
        "dispatched_by_iship ": dispatchedByIship,
        "commodity ": commodity?.toJson(),
        "port_of_origin_id": portOfOriginId?.toJson(),
        "port_of_destination_id": portOfDestinationId,
        "auction": auction,
        "status ": status?.toJson(),
        "type": type?.toJson(),
        "engine_type ": engineType?.toJson(),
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
        "title_state": titleState?.toJson(),
        "title_date": titleDate,
        "self_propelled": selfPropelled,
        "keys_included": keysIncluded,
        "keys_num": keysNum,
        "value": value,
        "notes": notes,
        "inland_carrier_id": inlandCarrierId,
        "pickup_location_id": pickupLocationId?.toJson(),
        "dropoff": dropoff?.toJson(),
        "buyer": buyer,
        "lot_num": lotNum,
        "estimated_pickup": estimatedPickup,
        "estimated_dropoff": estimatedDropoff,
        "actual_pickup": actualPickup,
        "actual_dropoff": actualDropoff,
        "google_link": googleLink,
        "main_image": mainImage,
        "images": images.map((x) => x).toList(),
        "docs": docs.map((x) => x?.toJson()).toList(),
      };

  @override
  String toString() {
    return "$id, $executedDate, $warehouse, $consignee, $consolidation, $masterShipperId, $dispatchedByIship, $commodity, $portOfOriginId, $portOfDestinationId, $auction, $status, $type, $engineType, $vin, $year, $make, $model, $color, $weight, $weightInLbs, $volume, $title, $titleNum, $titleState, $titleDate, $selfPropelled, $keysIncluded, $keysNum, $value, $notes, $inlandCarrierId, $pickupLocationId, $dropoff, $buyer, $lotNum, $estimatedPickup, $estimatedDropoff, $actualPickup, $actualDropoff, $googleLink, $mainImage, $images, $docs, ";
  }
}

class Commodity {
  Commodity({
    required this.id,
    required this.description,
    required this.scheduleBCode,
    required this.licenseType,
    required this.exportCode,
    required this.typeId,
    required this.status,
    required this.createDate,
  });

  final int? id;
  final String? description;
  final String? scheduleBCode;
  final String? licenseType;
  final String? exportCode;
  final String? typeId;
  final int? status;
  final DateTime? createDate;

  factory Commodity.fromJson(Map<String, dynamic> json) {
    return Commodity(
      id: json["id"],
      description: json["description"],
      scheduleBCode: json["schedule_b_code"],
      licenseType: json["license_type"],
      exportCode: json["export_code"],
      typeId: json["type_id"],
      status: json["status"],
      createDate: DateTime.tryParse(json["create_date"] ?? ""),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "description": description,
        "schedule_b_code": scheduleBCode,
        "license_type": licenseType,
        "export_code": exportCode,
        "type_id": typeId,
        "status": status,
        "create_date": createDate?.toIso8601String(),
      };

  @override
  String toString() {
    return "$id, $description, $scheduleBCode, $licenseType, $exportCode, $typeId, $status, $createDate, ";
  }
}

class Consolidation {
  Consolidation({
    required this.id,
    required this.value,
  });

  final int? id;
  final String? value;

  factory Consolidation.fromJson(Map<String, dynamic> json) {
    return Consolidation(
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

class Doc {
  Doc({
    required this.id,
    required this.type,
    required this.url,
  });

  final int? id;
  final String? type;
  final String? url;

  factory Doc.fromJson(Map<String, dynamic> json) {
    return Doc(
      id: json["id"],
      type: json["type"],
      url: json["url"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "type": type,
        "url": url,
      };

  @override
  String toString() {
    return "$id, $type, $url, ";
  }
}

class Dropoff {
  Dropoff({
    required this.id,
    required this.companyName,
    required this.firstName,
    required this.lastName,
    required this.address,
    required this.zip,
    required this.city,
    required this.state,
    required this.hoursOfOperation,
    required this.phone,
    required this.fax,
    required this.website,
    required this.status,
    required this.createDate,
    required this.estimatedPickupCost,
    required this.notes,
    required this.lastUpdateDate,
    required this.terminal,
    required this.taxIdNum,
    required this.showInBanner,
    required this.color,
  });

  final int? id;
  final String? companyName;
  final String? firstName;
  final String? lastName;
  final String? address;
  final String? zip;
  final String? city;
  final String? state;
  final String? hoursOfOperation;
  final String? phone;
  final String? fax;
  final String? website;
  final int? status;
  final DateTime? createDate;
  final int? estimatedPickupCost;
  final dynamic notes;
  final DateTime? lastUpdateDate;
  final String? terminal;
  final String? taxIdNum;
  final int? showInBanner;
  final dynamic color;

  factory Dropoff.fromJson(Map<String, dynamic> json) {
    return Dropoff(
      id: json["id"],
      companyName: json["company_name"],
      firstName: json["first_name"],
      lastName: json["last_name"],
      address: json["address"],
      zip: json["zip"],
      city: json["city"],
      state: json["state"],
      hoursOfOperation: json["hours_of_operation"],
      phone: json["phone"],
      fax: json["fax"],
      website: json["website"],
      status: json["status"],
      createDate: DateTime.tryParse(json["create_date"] ?? ""),
      estimatedPickupCost: json["estimated_pickup_cost"],
      notes: json["notes"],
      lastUpdateDate: DateTime.tryParse(json["last_update_date"] ?? ""),
      terminal: json["terminal"],
      taxIdNum: json["tax_id_num"],
      showInBanner: json["show_in_banner"],
      color: json["color"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "company_name": companyName,
        "first_name": firstName,
        "last_name": lastName,
        "address": address,
        "zip": zip,
        "city": city,
        "state": state,
        "hours_of_operation": hoursOfOperation,
        "phone": phone,
        "fax": fax,
        "website": website,
        "status": status,
        "create_date": createDate?.toIso8601String(),
        "estimated_pickup_cost": estimatedPickupCost,
        "notes": notes,
        "last_update_date": lastUpdateDate?.toIso8601String(),
        "terminal": terminal,
        "tax_id_num": taxIdNum,
        "show_in_banner": showInBanner,
        "color": color,
      };

  @override
  String toString() {
    return "$id, $companyName, $firstName, $lastName, $address, $zip, $city, $state, $hoursOfOperation, $phone, $fax, $website, $status, $createDate, $estimatedPickupCost, $notes, $lastUpdateDate, $terminal, $taxIdNum, $showInBanner, $color, ";
  }
}

class PortOfOriginId {
  PortOfOriginId({
    required this.id,
    required this.type,
    required this.name,
    required this.abbreviation,
    required this.code,
    required this.state,
    required this.cityId,
    required this.countryId,
    required this.aesPortOfUnloadingId,
    required this.aesPortOfUnloadingName,
    required this.aesOriginState,
    required this.status,
    required this.createDate,
    required this.lastUpdateDate,
  });

  final int? id;
  final dynamic type;
  final String? name;
  final String? abbreviation;
  final String? code;
  final String? state;
  final int? cityId;
  final int? countryId;
  final String? aesPortOfUnloadingId;
  final String? aesPortOfUnloadingName;
  final String? aesOriginState;
  final int? status;
  final DateTime? createDate;
  final DateTime? lastUpdateDate;

  factory PortOfOriginId.fromJson(Map<String, dynamic> json) {
    return PortOfOriginId(
      id: json["id"],
      type: json["type"],
      name: json["name"],
      abbreviation: json["abbreviation"],
      code: json["code"],
      state: json["state"],
      cityId: json["city_id"],
      countryId: json["country_id"],
      aesPortOfUnloadingId: json["aes_port_of_unloading_id"],
      aesPortOfUnloadingName: json["aes_port_of_unloading_name"],
      aesOriginState: json["aes_origin_state"],
      status: json["status"],
      createDate: DateTime.tryParse(json["create_date"] ?? ""),
      lastUpdateDate: DateTime.tryParse(json["last_update_date"] ?? ""),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "type": type,
        "name": name,
        "abbreviation": abbreviation,
        "code": code,
        "state": state,
        "city_id": cityId,
        "country_id": countryId,
        "aes_port_of_unloading_id": aesPortOfUnloadingId,
        "aes_port_of_unloading_name": aesPortOfUnloadingName,
        "aes_origin_state": aesOriginState,
        "status": status,
        "create_date": createDate?.toIso8601String(),
        "last_update_date": lastUpdateDate?.toIso8601String(),
      };

  @override
  String toString() {
    return "$id, $type, $name, $abbreviation, $code, $state, $cityId, $countryId, $aesPortOfUnloadingId, $aesPortOfUnloadingName, $aesOriginState, $status, $createDate, $lastUpdateDate, ";
  }
}

class TitleState {
  TitleState({
    required this.id,
    required this.name,
    required this.abbreviation,
    required this.status,
  });

  final int? id;
  final String? name;
  final String? abbreviation;
  final int? status;

  factory TitleState.fromJson(Map<String, dynamic> json) {
    return TitleState(
      id: json["id"],
      name: json["name"],
      abbreviation: json["abbreviation"],
      status: json["status"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "abbreviation": abbreviation,
        "status": status,
      };

  @override
  String toString() {
    return "$id, $name, $abbreviation, $status, ";
  }
}
