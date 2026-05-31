import 'dart:convert';

InventoryDetailsResp inventoryDetailsRespFromJson(String str) =>
    InventoryDetailsResp.fromJson(json.decode(str));

String inventoryDetailsRespToJson(InventoryDetailsResp data) =>
    json.encode(data.toJson());

class InventoryDetailsResp {
  Result? result;
  bool? isOk;
  Message? message;

  InventoryDetailsResp({this.result, this.isOk, this.message});

  InventoryDetailsResp.fromJson(Map<String, dynamic> json) {
    result =
        json['result'] != null ? new Result.fromJson(json['result']) : null;
    isOk = json['isOk'];
    message =
        json['message'] != null ? new Message.fromJson(json['message']) : null;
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
    required this.timeline,
    required this.images,
    required this.docs,
    required this.shipment,
  });

  final int? id;
  final DateTime? executedDate;
  final Warehouse? warehouse;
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
  final dynamic pickupLocationId;
  final dynamic dropoff;
  final String? buyer;
  final String? lotNum;
  final String? estimatedPickup;
  final String? estimatedDropoff;
  final String? actualPickup;
  final String? actualDropoff;
  final String? googleLink;
  final String? mainImage;
  final List<Timeline> timeline;
  final List<dynamic> images;
  final List<Doc> docs;
  final Shipment? shipment;

  factory Result.fromJson(Map<String, dynamic> json) {
    return Result(
      id: json["id"],
      executedDate: DateTime.tryParse(json["executed_date"] ?? ""),
      warehouse: json["warehouse"] == null
          ? null
          : Warehouse.fromJson(json["warehouse"]),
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
      value: json["value"] is int
          ? (json["value"] as int).toDouble()
          : json["value"] as double?,
      notes: json["notes"],
      inlandCarrierId: json["inland_carrier_id"],
      pickupLocationId: json["pickup_location_id"],
      dropoff: json["dropoff"],
      buyer: json["buyer"],
      lotNum: json["lot_num"],
      estimatedPickup: json["estimated_pickup"],
      estimatedDropoff: json["estimated_dropoff"],
      actualPickup: json["actual_pickup"],
      actualDropoff: json["actual_dropoff"],
      googleLink: json["google_link"],
      mainImage: json["main_image"],
      timeline: json["timeline"] == null
          ? []
          : List<Timeline>.from(
              json["timeline"]!.map((x) => Timeline.fromJson(x))),
      images: json["images"] == null
          ? []
          : List<dynamic>.from(json["images"]!.map((x) => x)),
      docs: json["docs"] == null
          ? []
          : List<Doc>.from(json["docs"]!.map((x) => Doc.fromJson(x))),
      shipment:
          json["shipment"] == null ? null : Shipment.fromJson(json["shipment"]),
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
        "pickup_location_id": pickupLocationId,
        "dropoff": dropoff,
        "buyer": buyer,
        "lot_num": lotNum,
        "estimated_pickup": estimatedPickup,
        "estimated_dropoff": estimatedDropoff,
        "actual_pickup": actualPickup,
        "actual_dropoff": actualDropoff,
        "google_link": googleLink,
        "main_image": mainImage,
        "timeline": timeline.map((x) => x?.toJson()).toList(),
        "images": images.map((x) => x).toList(),
        "docs": docs.map((x) => x?.toJson()).toList(),
        "shipment": shipment?.toJson(),
      };

  @override
  String toString() {
    return "$id, $executedDate, $warehouse, $consignee, $consolidation, $masterShipperId, $dispatchedByIship, $commodity, $portOfOriginId, $portOfDestinationId, $auction, $status, $type, $engineType, $vin, $year, $make, $model, $color, $weight, $weightInLbs, $volume, $title, $titleNum, $titleState, $titleDate, $selfPropelled, $keysIncluded, $keysNum, $value, $notes, $inlandCarrierId, $pickupLocationId, $dropoff, $buyer, $lotNum, $estimatedPickup, $estimatedDropoff, $actualPickup, $actualDropoff, $googleLink, $mainImage,  $timeline, $images, $docs, $shipment, ";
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

class Warehouse {
  Warehouse({
    required this.id,
    required this.companyName,
    required this.terminal,
    required this.firstName,
    required this.lastName,
    required this.taxIdNum,
    required this.address,
    required this.zip,
    required this.city,
    required this.state,
    required this.phone,
    required this.hoursOfOperation,
    required this.fax,
    required this.website,
    required this.showInBanner,
    required this.color,
    required this.status,
    required this.createDate,
    required this.lastUpdateDate,
  });

  final int? id;
  final String? companyName;
  final String? terminal;
  final String? firstName;
  final String? lastName;
  final String? taxIdNum;
  final String? address;
  final String? zip;
  final String? city;
  final String? state;
  final String? phone;
  final String? hoursOfOperation;
  final String? fax;
  final String? website;
  final int? showInBanner;
  final dynamic color;
  final int? status;
  final DateTime? createDate;
  final DateTime? lastUpdateDate;

  factory Warehouse.fromJson(Map<String, dynamic> json) {
    return Warehouse(
      id: json["id"],
      companyName: json["company_name"],
      terminal: json["terminal"],
      firstName: json["first_name"],
      lastName: json["last_name"],
      taxIdNum: json["tax_id_num"],
      address: json["address"],
      zip: json["zip"],
      city: json["city"],
      state: json["state"],
      phone: json["phone"],
      hoursOfOperation: json["hours_of_operation"],
      fax: json["fax"],
      website: json["website"],
      showInBanner: json["show_in_banner"],
      color: json["color"],
      status: json["status"],
      createDate: DateTime.tryParse(json["create_date"] ?? ""),
      lastUpdateDate: DateTime.tryParse(json["last_update_date"] ?? ""),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "company_name": companyName,
        "terminal": terminal,
        "first_name": firstName,
        "last_name": lastName,
        "tax_id_num": taxIdNum,
        "address": address,
        "zip": zip,
        "city": city,
        "state": state,
        "phone": phone,
        "hours_of_operation": hoursOfOperation,
        "fax": fax,
        "website": website,
        "show_in_banner": showInBanner,
        "color": color,
        "status": status,
        "create_date": createDate?.toIso8601String(),
        "last_update_date": lastUpdateDate?.toIso8601String(),
      };

  @override
  String toString() {
    return "$id, $companyName, $terminal, $firstName, $lastName, $taxIdNum, $address, $zip, $city, $state, $phone, $hoursOfOperation, $fax, $website, $showInBanner, $color, $status, $createDate, $lastUpdateDate, ";
  }
}

class Shipment {
  Shipment({
    required this.id,
    required this.executedDate,
    required this.idRefNum,
    required this.bookingNumber,
    required this.portOfOrigin,
    required this.portOfDestination,
    required this.firstReceiver,
    required this.lastReceiver,
    required this.departureDay,
    required this.arrivalDay,
    required this.containerSize,
    required this.number,
  });

  final int? id;
  final DateTime? executedDate;
  final String? idRefNum;
  final String? bookingNumber;
  final String? portOfOrigin;
  final String? portOfDestination;
  final DateTime? firstReceiver;
  final DateTime? lastReceiver;
  final DateTime? departureDay;
  final DateTime? arrivalDay;
  final String? containerSize;
  final String? number;

  factory Shipment.fromJson(Map<String, dynamic> json) {
    return Shipment(
      id: json["id"],
      executedDate: DateTime.tryParse(json["executed_date"] ?? ""),
      idRefNum: json["id_ref_num"],
      bookingNumber: json["booking_number"],
      portOfOrigin: json["port_of_origin"],
      portOfDestination: json["port_of_destination"],
      firstReceiver: DateTime.tryParse(json["first_receiver"] ?? ""),
      lastReceiver: DateTime.tryParse(json["last_receiver"] ?? ""),
      departureDay: DateTime.tryParse(json["departure_day"] ?? ""),
      arrivalDay: DateTime.tryParse(json["arrival_day"] ?? ""),
      containerSize: json["container_size"],
      number: json["number"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "executed_date": executedDate?.toIso8601String(),
        "id_ref_num": idRefNum,
        "booking_number": bookingNumber,
        "port_of_origin": portOfOrigin,
        "port_of_destination": portOfDestination,
        "first_receiver": firstReceiver?.toIso8601String(),
        "last_receiver": lastReceiver?.toIso8601String(),
        "departure_day": departureDay?.toIso8601String(),
        "arrival_day": arrivalDay?.toIso8601String(),
        "container_size": containerSize,
        "number": number,
      };

  @override
  String toString() {
    return "$id, $executedDate, $idRefNum, $bookingNumber, $portOfOrigin, $portOfDestination, $firstReceiver, $lastReceiver, $departureDay, $arrivalDay, $containerSize, $number, ";
  }
}

class Timeline {
  Timeline({
    required this.id,
    required this.title,
    required this.message,
    required this.icon,
    required this.color,
    required this.createDate,
    required this.endDate,
  });

  final int? id;
  final String? title;
  final String? message;
  final String? icon;
  final String? color;
  final DateTime? createDate;
  final DateTime? endDate;

  factory Timeline.fromJson(Map<String, dynamic> json) {
    return Timeline(
      id: json["id"],
      title: json["title"],
      message: json["message"],
      icon: json["icon"],
      color: json["color"],
      createDate: DateTime.tryParse(json["create_date"] ?? ""),
      endDate: DateTime.tryParse(json["end_date"] ?? ""),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "message": message,
        "icon": icon,
        "color": color,
        "create_date": createDate?.toIso8601String(),
        "end_date": endDate?.toIso8601String(),
      };

  @override
  String toString() {
    return "$id, $title, $message, $icon, $color, $createDate, $endDate, ";
  }
}
