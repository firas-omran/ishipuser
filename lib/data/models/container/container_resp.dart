import 'dart:convert';

ContainerResp containerRespFromJson(String str) =>
    ContainerResp.fromJson(json.decode(str));

String containerRespToJson(ContainerResp data) => json.encode(data.toJson());

class ContainerResp {
  ContainerResp({
    required this.result,
    required this.isOk,
    required this.pagesCount,
    required this.totalNumber,
  });

  final List<Result> result;
  final bool? isOk;
  final int? pagesCount;
  final String? totalNumber;

  factory ContainerResp.fromJson(Map<String, dynamic> json) {
    return ContainerResp(
      result: json["result"] == null
          ? []
          : List<Result>.from(json["result"]!.map((x) => Result.fromJson(x))),
      isOk: json["isOk"],
      pagesCount: json["pagesCount"],
      totalNumber: json["totalNumber"],
    );
  }

  Map<String, dynamic> toJson() => {
        "result": result.map((x) => x?.toJson()).toList(),
        "isOk": isOk,
        "pagesCount": pagesCount,
        "totalNumber": totalNumber,
      };

  @override
  String toString() {
    return "$result, $isOk, $pagesCount, $totalNumber, ";
  }
}

Result resultFromJson(String str) => Result.fromJson(json.decode(str));

String resultToJson(Result data) => json.encode(data.toJson());

class Result {
  Result({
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
  final Consingee? portOfLoading;
  final String? bookingNum;
  final String? containerNum;
  final String? sealNum;
  final String? ssLine;
  final Consingee? destination;
  final String? epd;
  final String? cutOff;
  final String? etd;
  final String? eta;
  final Consingee? consingee;
  final Consingee? status;
  final List<Inventory> inventories;
  final List<Image> images;

  factory Result.fromJson(Map<String, dynamic> json) {
    return Result(
      id: json["id"],
      portOfLoading: json["portOfLoading"] == null
          ? null
          : Consingee.fromJson(json["portOfLoading"]),
      bookingNum: json["bookingNum"],
      containerNum: json["containerNum"],
      sealNum: json["sealNum"],
      ssLine: json["ssLine"],
      destination: json["destination"] == null
          ? null
          : Consingee.fromJson(json["destination"]),
      epd: json["epd"],
      cutOff: json["cutOff"],
      etd: json["etd"],
      eta: json["eta"],
      consingee: json["consingee"] == null
          ? null
          : Consingee.fromJson(json["consingee"]),
      status:
          json["status"] == null ? null : Consingee.fromJson(json["status"]),
      inventories: json["inventories"] == null
          ? []
          : List<Inventory>.from(
              json["inventories"]!.map((x) => Inventory.fromJson(x))),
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
        "inventories": inventories.map((x) => x?.toJson()).toList(),
        "images": images.map((x) => x?.toJson()).toList(),
      };

  @override
  String toString() {
    return "$id, $portOfLoading, $bookingNum, $containerNum, $sealNum, $ssLine, $destination, $epd, $cutOff, $etd, $eta, $consingee, $status, $inventories, $images, ";
  }
}

PortOfLoading portOfLoadingFromJson(String str) =>
    PortOfLoading.fromJson(json.decode(str));

String portOfLoadingToJson(PortOfLoading data) => json.encode(data.toJson());

class PortOfLoading {
  PortOfLoading({
    required this.id,
    required this.value,
  });

  final int? id;
  final int? value;

  factory PortOfLoading.fromJson(Map<String, dynamic> json) {
    return PortOfLoading(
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

Consingee consingeeFromJson(String str) => Consingee.fromJson(json.decode(str));

String consingeeToJson(Consingee data) => json.encode(data.toJson());

class Consingee {
  Consingee({
    required this.id,
    required this.value,
  });

  final int? id;
  final String? value;

  factory Consingee.fromJson(Map<String, dynamic> json) {
    return Consingee(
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

Inventory inventoryFromJson(String str) => Inventory.fromJson(json.decode(str));

String inventoryToJson(Inventory data) => json.encode(data.toJson());

class Inventory {
  Inventory({
    required this.id,
    required this.customer,
    required this.executedDate,
    required this.executedPlace,
    required this.portOfLoading,
    required this.facility,
    required this.doc,
    required this.vin,
    required this.year,
    required this.make,
    required this.model,
    required this.weight,
    required this.value,
    required this.color,
    required this.gasoline,
    required this.coneNumber,
    required this.key,
    required this.keysNumber,
    required this.title,
    required this.bos,
    required this.bosFile,
    required this.bosType,
    required this.bosShipper,
    required this.sdCard,
    required this.status,
    required this.ensureStatus,
    required this.consingee,
    required this.destenation,
    required this.container,
    required this.images,
    required this.charger,
    required this.videos,
    required this.isEnsured,
  });

  final int? id;
  final Customer? customer;
  final String? executedDate;
  final String? executedPlace;
  final Consingee? portOfLoading;
  final Consingee? facility;
  final String? doc;
  final String? vin;
  final int? year;
  final String? make;
  final String? model;
  final int? weight;
  final String? value;
  final String? color;
  final String? gasoline;
  final String? coneNumber;
  final bool? key;
  final int? keysNumber;
  final Title? title;
  final Consingee? bos;
  final String? bosFile;
  final Consingee? bosType;
  final Consingee? bosShipper;
  final bool? sdCard;
  final Consingee? status;
  final Consingee? ensureStatus;
  final Consingee? consingee;
  final Consingee? destenation;
  final Container? container;
  final List<Image> images;
  final bool? charger;
  final List<Image> videos;
  final Consingee? isEnsured;

  factory Inventory.fromJson(Map<String, dynamic> json) {
    return Inventory(
      id: json["id"],
      customer:
          json["customer"] == null ? null : Customer.fromJson(json["customer"]),
      executedDate: json["executedDate"],
      executedPlace: json["executedPlace"],
      portOfLoading: json["portOfLoading"] == null
          ? null
          : Consingee.fromJson(json["portOfLoading"]),
      facility: json["facility"] == null
          ? null
          : Consingee.fromJson(json["facility"]),
      doc: json["doc"],
      vin: json["vin"],
      year: json["year"],
      make: json["make"],
      model: json["model"],
      weight: json["weight"],
      value: json["value"],
      color: json["color"],
      gasoline: json["gasoline"],
      coneNumber: json["cone_number"],
      key: json["key"],
      keysNumber: json["keys_number"],
      title: json["title"] == null ? null : Title.fromJson(json["title"]),
      bos: json["bos"] == null ? null : Consingee.fromJson(json["bos"]),
      bosFile: json["bos_file"],
      bosType: json["bos_type"] == null
          ? null
          : Consingee.fromJson(json["bos_type"]),
      bosShipper: json["bos_shipper"] == null
          ? null
          : Consingee.fromJson(json["bos_shipper"]),
      sdCard: json["sd_card"],
      status:
          json["status"] == null ? null : Consingee.fromJson(json["status"]),
      ensureStatus: json["ensure_status"] == null
          ? null
          : Consingee.fromJson(json["ensure_status"]),
      consingee: json["consingee"] == null
          ? null
          : Consingee.fromJson(json["consingee"]),
      destenation: json["destenation"] == null
          ? null
          : Consingee.fromJson(json["destenation"]),
      container: json["container"] == null
          ? null
          : Container.fromJson(json["container"]),
      images: json["images"] == null
          ? []
          : List<Image>.from(json["images"]!.map((x) => Image.fromJson(x))),
      charger: json["charger"],
      videos: json["videos"] == null
          ? []
          : List<Image>.from(json["videos"]!.map((x) => Image.fromJson(x))),
      isEnsured: json["isEnsured"] == null
          ? null
          : Consingee.fromJson(json["isEnsured"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "customer": customer?.toJson(),
        "executedDate": executedDate,
        "executedPlace": executedPlace,
        "portOfLoading": portOfLoading?.toJson(),
        "facility": facility?.toJson(),
        "doc": doc,
        "vin": vin,
        "year": year,
        "make": make,
        "model": model,
        "weight": weight,
        "value": value,
        "color": color,
        "gasoline": gasoline,
        "cone_number": coneNumber,
        "key": key,
        "keys_number": keysNumber,
        "title": title?.toJson(),
        "bos": bos?.toJson(),
        "bos_file": bosFile,
        "bos_type": bosType?.toJson(),
        "bos_shipper": bosShipper?.toJson(),
        "sd_card": sdCard,
        "status": status?.toJson(),
        "ensure_status": ensureStatus?.toJson(),
        "consingee": consingee?.toJson(),
        "destenation": destenation?.toJson(),
        "container": container?.toJson(),
        "images": images.map((x) => x?.toJson()).toList(),
        "charger": charger,
        "videos": videos.map((x) => x?.toJson()).toList(),
        "isEnsured": isEnsured?.toJson(),
      };

  @override
  String toString() {
    return "$id, $customer, $executedDate, $executedPlace, $portOfLoading, $facility, $doc, $vin, $year, $make, $model, $weight, $value, $color, $gasoline, $coneNumber, $key, $keysNumber, $title, $bos, $bosFile, $bosType, $bosShipper, $sdCard, $status, $ensureStatus, $consingee, $destenation,$container , $images, $charger, $videos, $isEnsured, ";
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
  });

  final int? id;
  final Consingee? portOfLoading;
  final String? bookingNum;
  final String? containerNum;
  final String? sealNum;
  final String? ssLine;
  final Consingee? destination;
  final String? epd;
  final String? cutOff;
  final String? etd;
  final String? eta;
  final Consingee? consingee;
  final Consingee? status;

  factory Container.fromJson(Map<String, dynamic> json) {
    return Container(
      id: json["id"],
      portOfLoading: json["portOfLoading"] == null
          ? null
          : Consingee.fromJson(json["portOfLoading"]),
      bookingNum: json["bookingNum"],
      containerNum: json["containerNum"],
      sealNum: json["sealNum"],
      ssLine: json["ssLine"],
      destination: json["destination"] == null
          ? null
          : Consingee.fromJson(json["destination"]),
      epd: json["epd"],
      cutOff: json["cutOff"],
      etd: json["etd"],
      eta: json["eta"],
      consingee: json["consingee"] == null
          ? null
          : Consingee.fromJson(json["consingee"]),
      status:
          json["status"] == null ? null : Consingee.fromJson(json["status"]),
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
      };

  @override
  String toString() {
    return "$id, $portOfLoading, $bookingNum, $containerNum, $sealNum, $ssLine, $destination, $epd, $cutOff, $etd, $eta, $consingee, $status, ";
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

  final Consingee? title;
  final Consingee? titleShipper;
  final String? titleNumber;
  final Consingee? titleState;
  final String? titleScan;
  final String? titleReceiveDate;
  final String? titleReceiveTrackingNumber;

  factory Title.fromJson(Map<String, dynamic> json) {
    return Title(
      title: json["title"] == null ? null : Consingee.fromJson(json["title"]),
      titleShipper: json["title_shipper"] == null
          ? null
          : Consingee.fromJson(json["title_shipper"]),
      titleNumber: json["title_number"],
      titleState: json["title_state"] == null
          ? null
          : Consingee.fromJson(json["title_state"]),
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
