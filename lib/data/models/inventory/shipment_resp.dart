import 'dart:convert';

ShipmentResp shipmentRespFromJson(String str) =>
    ShipmentResp.fromJson(json.decode(str));

String shipmentRespToJson(ShipmentResp data) => json.encode(data.toJson());

class ShipmentResp {
  ShipmentResp({
    required this.result,
    required this.isOk,
    required this.message,
  });

  final List<Result> result;
  final bool? isOk;
  final Message? message;

  factory ShipmentResp.fromJson(Map<String, dynamic> json) {
    return ShipmentResp(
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
    required this.idRefNum,
    required this.consignee,
    required this.shipmentType,
    required this.booking,
    required this.loadedBy,
    required this.bookingOnly,
    required this.customerTypeInShipment,
    required this.forwarder,
    required this.notifyParts,
    required this.vessel,
    required this.carrier,
    required this.pointOfOrigin,
    required this.portOfOrigin,
    required this.portOfDestination,
    required this.firstReceiver,
    required this.lastReceiver,
    required this.cutOff,
    required this.docCutOff,
    required this.departureDay,
    required this.arrivalDay,
    required this.terminal,
    required this.containerSize,
    required this.number,
    required this.sealNum,
    required this.cargoDescription,
    required this.cargo,
    required this.freightType,
    required this.releaseType,
    required this.consolidationShipment,
    required this.gateOutDate,
    required this.gateInDate,
    required this.notes,
    required this.googleLink,
    required this.status,
    required this.docs,
    required this.timeline,
  });

  final int? id;
  final DateTime? executedDate;
  final String? idRefNum;
  final Consignee? consignee;
  final CustomerTypeInShipment? shipmentType;
  final String? booking;
  final LoadedBy? loadedBy;
  final dynamic bookingOnly;
  final CustomerTypeInShipment? customerTypeInShipment;
  final Forwarder? forwarder;
  final NotifyParts? notifyParts;
  final String? vessel;
  final String? carrier;
  final String? pointOfOrigin;
  final String? portOfOrigin;
  final String? portOfDestination;
  final DateTime? firstReceiver;
  final DateTime? lastReceiver;
  final DateTime? cutOff;
  final DateTime? docCutOff;
  final DateTime? departureDay;
  final DateTime? arrivalDay;
  final String? terminal;
  final String? containerSize;
  final String? number;
  final String? sealNum;
  final String? cargoDescription;
  final List<Cargo> cargo;
  final CustomerTypeInShipment? freightType;
  final CustomerTypeInShipment? releaseType;
  final int? consolidationShipment;
  final String? gateOutDate;
  final String? gateInDate;
  final String? notes;
  final String? googleLink;
  final CustomerTypeInShipment? status;
  final List<dynamic> docs;
  final List<Timeline> timeline;

  factory Result.fromJson(Map<String, dynamic> json) {
    return Result(
      id: json["id"],
      executedDate: DateTime.tryParse(json["executed_date"] ?? ""),
      idRefNum: json["id_ref_num"],
      consignee: json["consignee"] == null
          ? null
          : Consignee.fromJson(json["consignee"]),
      shipmentType: json["shipment_type"] == null
          ? null
          : CustomerTypeInShipment.fromJson(json["shipment_type"]),
      booking: json["booking"],
      loadedBy: json["loaded_by"] == null
          ? null
          : LoadedBy.fromJson(json["loaded_by"]),
      bookingOnly: json["booking_only"],
      customerTypeInShipment: json["customer_type_in_shipment"] == null
          ? null
          : CustomerTypeInShipment.fromJson(json["customer_type_in_shipment"]),
      forwarder: json["forwarder"] == null
          ? null
          : Forwarder.fromJson(json["forwarder"]),
      notifyParts: json["notify_parts"] == null
          ? null
          : NotifyParts.fromJson(json["notify_parts"]),
      vessel: json["vessel"],
      carrier: json["carrier"],
      pointOfOrigin: json["point_of_origin"],
      portOfOrigin: json["port_of_origin"],
      portOfDestination: json["port_of_destination"],
      firstReceiver: DateTime.tryParse(json["first_receiver"] ?? ""),
      lastReceiver: DateTime.tryParse(json["last_receiver"] ?? ""),
      cutOff: DateTime.tryParse(json["cut_off"] ?? ""),
      docCutOff: DateTime.tryParse(json["doc_cut_off"] ?? ""),
      departureDay: DateTime.tryParse(json["departure_day"] ?? ""),
      arrivalDay: DateTime.tryParse(json["arrival_day"] ?? ""),
      terminal: json["terminal"],
      containerSize: json["container_size"],
      number: json["number"],
      sealNum: json["seal_num"],
      cargoDescription: json["cargo_description"],
      cargo: json["cargo"] == null
          ? []
          : List<Cargo>.from(json["cargo"]!.map((x) => Cargo.fromJson(x))),
      freightType: json["freight_type"] == null
          ? null
          : CustomerTypeInShipment.fromJson(json["freight_type"]),
      releaseType: json["release_type"] == null
          ? null
          : CustomerTypeInShipment.fromJson(json["release_type"]),
      consolidationShipment: json["consolidation_shipment"],
      gateOutDate: json["gate_out_date"],
      gateInDate: json["gate_in_date"],
      notes: json["notes"],
      googleLink: json["google_link"],
      status: json["status"] == null
          ? null
          : CustomerTypeInShipment.fromJson(json["status"]),
      docs: json["docs"] == null
          ? []
          : List<dynamic>.from(json["docs"]!.map((x) => x)),
      timeline: json["timeline"] == null
          ? []
          : List<Timeline>.from(
              json["timeline"]!.map((x) => Timeline.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "executed_date": executedDate?.toIso8601String(),
        "id_ref_num": idRefNum,
        "consignee": consignee?.toJson(),
        "shipment_type": shipmentType?.toJson(),
        "booking": booking,
        "loaded_by": loadedBy?.toJson(),
        "booking_only": bookingOnly,
        "customer_type_in_shipment": customerTypeInShipment?.toJson(),
        "forwarder": forwarder?.toJson(),
        "notify_parts": notifyParts?.toJson(),
        "vessel": vessel,
        "carrier": carrier,
        "point_of_origin": pointOfOrigin,
        "port_of_origin": portOfOrigin,
        "port_of_destination": portOfDestination,
        "first_receiver": firstReceiver?.toIso8601String(),
        "last_receiver": lastReceiver?.toIso8601String(),
        "cut_off": cutOff?.toIso8601String(),
        "doc_cut_off": docCutOff?.toIso8601String(),
        "departure_day": departureDay?.toIso8601String(),
        "arrival_day": arrivalDay?.toIso8601String(),
        "terminal": terminal,
        "container_size": containerSize,
        "number": number,
        "seal_num": sealNum,
        "cargo_description": cargoDescription,
        "cargo": cargo.map((x) => x?.toJson()).toList(),
        "freight_type": freightType?.toJson(),
        "release_type": releaseType?.toJson(),
        "consolidation_shipment": consolidationShipment,
        "gate_out_date": gateOutDate,
        "gate_in_date": gateInDate,
        "notes": notes,
        "google_link": googleLink,
        "status": status?.toJson(),
        "docs": docs.map((x) => x).toList(),
        "timeline": timeline.map((x) => x?.toJson()).toList(),
      };

  @override
  String toString() {
    return "$id, $executedDate, $idRefNum, $consignee, $shipmentType, $booking, $loadedBy, $bookingOnly, $customerTypeInShipment, $forwarder, $notifyParts, $vessel, $carrier, $pointOfOrigin, $portOfOrigin, $portOfDestination, $firstReceiver, $lastReceiver, $cutOff, $docCutOff, $departureDay, $arrivalDay, $terminal, $containerSize, $number, $sealNum, $cargoDescription, $cargo, $freightType, $releaseType, $consolidationShipment, $gateOutDate, $gateInDate, $notes, $googleLink, $status, $docs, $timeline, ";
  }
}

class Cargo {
  Cargo({
    required this.id,
    required this.vin,
    required this.code,
    required this.year,
    required this.make,
    required this.model,
  });

  final int? id;
  final String? vin;
  final String? code;
  final String? year;
  final String? make;
  final String? model;

  factory Cargo.fromJson(Map<String, dynamic> json) {
    return Cargo(
      id: json["id"],
      vin: json["vin"],
      code: json["code"],
      year: json["year"],
      make: json["make"],
      model: json["model"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "vin": vin,
        "code": code,
        "year": year,
        "make": make,
        "model": model,
      };

  @override
  String toString() {
    return "$id, $vin, $code, $year, $make, $model, ";
  }
}

class Consignee {
  Consignee({
    required this.id,
    required this.companyName,
    required this.firstName,
    required this.lastName,
    required this.address,
    required this.zip,
    required this.state,
    required this.city,
    required this.country,
  });

  final int? id;
  final String? companyName;
  final String? firstName;
  final String? lastName;
  final String? address;
  final String? zip;
  final String? state;
  final String? city;
  final String? country;

  factory Consignee.fromJson(Map<String, dynamic> json) {
    return Consignee(
      id: json["id"],
      companyName: json["company_name"],
      firstName: json["first_name"],
      lastName: json["last_name"],
      address: json["address"],
      zip: json["zip"],
      state: json["state"],
      city: json["city"],
      country: json["country"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "company_name": companyName,
        "first_name": firstName,
        "last_name": lastName,
        "address": address,
        "zip": zip,
        "state": state,
        "city": city,
        "country": country,
      };

  @override
  String toString() {
    return "$id, $companyName, $firstName, $lastName, $address, $zip, $state, $city, $country, ";
  }
}

class CustomerTypeInShipment {
  CustomerTypeInShipment({
    required this.id,
    required this.value,
    required this.color,
  });

  final int? id;
  final String? value;
  final String? color;

  factory CustomerTypeInShipment.fromJson(Map<String, dynamic> json) {
    return CustomerTypeInShipment(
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

class Forwarder {
  Forwarder({
    required this.id,
    required this.idNum,
    required this.companyName,
    required this.firstName,
    required this.lastName,
    required this.address,
    required this.zip,
    required this.cityId,
    required this.state,
    required this.phone,
    required this.website,
    required this.fmcNum,
    required this.notes,
    required this.status,
    required this.createDate,
  });

  final int? id;
  final String? idNum;
  final String? companyName;
  final String? firstName;
  final String? lastName;
  final String? address;
  final int? zip;
  final int? cityId;
  final String? state;
  final String? phone;
  final String? website;
  final String? fmcNum;
  final String? notes;
  final int? status;
  final DateTime? createDate;

  factory Forwarder.fromJson(Map<String, dynamic> json) {
    return Forwarder(
      id: json["id"],
      idNum: json["id_num"],
      companyName: json["company_name"],
      firstName: json["first_name"],
      lastName: json["last_name"],
      address: json["address"],
      zip: json["zip"],
      cityId: json["city_id"],
      state: json["state"],
      phone: json["phone"],
      website: json["website"],
      fmcNum: json["fmc_num"],
      notes: json["notes"],
      status: json["status"],
      createDate: DateTime.tryParse(json["create_date"] ?? ""),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "id_num": idNum,
        "company_name": companyName,
        "first_name": firstName,
        "last_name": lastName,
        "address": address,
        "zip": zip,
        "city_id": cityId,
        "state": state,
        "phone": phone,
        "website": website,
        "fmc_num": fmcNum,
        "notes": notes,
        "status": status,
        "create_date": createDate?.toIso8601String(),
      };

  @override
  String toString() {
    return "$id, $idNum, $companyName, $firstName, $lastName, $address, $zip, $cityId, $state, $phone, $website, $fmcNum, $notes, $status, $createDate, ";
  }
}

class LoadedBy {
  LoadedBy({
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

  factory LoadedBy.fromJson(Map<String, dynamic> json) {
    return LoadedBy(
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

class NotifyParts {
  NotifyParts({
    required this.id,
    required this.userId,
    required this.company,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.idType,
    required this.identification,
    required this.address,
    required this.streetNumber,
    required this.zip,
    required this.state,
    required this.cityId,
    required this.countryId,
    required this.phone,
    required this.fax,
    required this.notes,
    required this.status,
    required this.createDate,
    required this.lastUpdateDate,
  });

  final int? id;
  final int? userId;
  final String? company;
  final String? firstName;
  final String? lastName;
  final String? email;
  final int? idType;
  final dynamic identification;
  final String? address;
  final dynamic streetNumber;
  final String? zip;
  final String? state;
  final int? cityId;
  final int? countryId;
  final String? phone;
  final String? fax;
  final String? notes;
  final int? status;
  final DateTime? createDate;
  final DateTime? lastUpdateDate;

  factory NotifyParts.fromJson(Map<String, dynamic> json) {
    return NotifyParts(
      id: json["id"],
      userId: json["user_id"],
      company: json["company"],
      firstName: json["first_name"],
      lastName: json["last_name"],
      email: json["email"],
      idType: json["id_type"],
      identification: json["identification"],
      address: json["address"],
      streetNumber: json["street_number"],
      zip: json["zip"],
      state: json["state"],
      cityId: json["city_id"],
      countryId: json["country_id"],
      phone: json["phone"],
      fax: json["fax"],
      notes: json["notes"],
      status: json["status"],
      createDate: DateTime.tryParse(json["create_date"] ?? ""),
      lastUpdateDate: DateTime.tryParse(json["last_update_date"] ?? ""),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "company": company,
        "first_name": firstName,
        "last_name": lastName,
        "email": email,
        "id_type": idType,
        "identification": identification,
        "address": address,
        "street_number": streetNumber,
        "zip": zip,
        "state": state,
        "city_id": cityId,
        "country_id": countryId,
        "phone": phone,
        "fax": fax,
        "notes": notes,
        "status": status,
        "create_date": createDate?.toIso8601String(),
        "last_update_date": lastUpdateDate?.toIso8601String(),
      };

  @override
  String toString() {
    return "$id, $userId, $company, $firstName, $lastName, $email, $idType, $identification, $address, $streetNumber, $zip, $state, $cityId, $countryId, $phone, $fax, $notes, $status, $createDate, $lastUpdateDate, ";
  }
}

class Timeline {
  Timeline({
    required this.id,
    required this.shipmentId,
    required this.shipmentItnNum,
    required this.oldItn,
    required this.type,
    required this.title,
    required this.body,
    required this.color,
    required this.icon,
    required this.date,
    required this.dueDate,
    required this.admin,
    required this.createDate,
    required this.lastUpdateDate,
  });

  final int? id;
  final int? shipmentId;
  final String? shipmentItnNum;
  final dynamic oldItn;
  final String? type;
  final String? title;
  final String? body;
  final String? color;
  final dynamic icon;
  final DateTime? date;
  final DateTime? dueDate;
  final int? admin;
  final DateTime? createDate;
  final dynamic lastUpdateDate;

  factory Timeline.fromJson(Map<String, dynamic> json) {
    return Timeline(
      id: json["id"],
      shipmentId: json["shipment_id"],
      shipmentItnNum: json["shipment_itn_num"],
      oldItn: json["old_itn"],
      type: json["type"],
      title: json["title"],
      body: json["body"],
      color: json["color"],
      icon: json["icon"],
      date: DateTime.tryParse(json["date"] ?? ""),
      dueDate: DateTime.tryParse(json["due_date"] ?? ""),
      admin: json["admin"],
      createDate: DateTime.tryParse(json["create_date"] ?? ""),
      lastUpdateDate: json["last_update_date"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "shipment_id": shipmentId,
        "shipment_itn_num": shipmentItnNum,
        "old_itn": oldItn,
        "type": type,
        "title": title,
        "body": body,
        "color": color,
        "icon": icon,
        "date": date?.toIso8601String(),
        "due_date": dueDate?.toIso8601String(),
        "admin": admin,
        "create_date": createDate?.toIso8601String(),
        "last_update_date": lastUpdateDate,
      };

  @override
  String toString() {
    return "$id, $shipmentId, $shipmentItnNum, $oldItn, $type, $title, $body, $color, $icon, $date, $dueDate, $admin, $createDate, $lastUpdateDate, ";
  }
}
