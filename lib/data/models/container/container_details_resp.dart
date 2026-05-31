import 'dart:convert';

ContainerDetailsResp containerDetailsRespFromJson(String str) =>
    ContainerDetailsResp.fromJson(json.decode(str));

String containerDetailsRespToJson(ContainerDetailsResp data) =>
    json.encode(data.toJson());

class ContainerDetailsResp {
  Result? result;
  bool? isOk;
  Message? message;

  ContainerDetailsResp({this.result, this.isOk, this.message});

  ContainerDetailsResp.fromJson(Map<String, dynamic> json) {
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

Result resultFromJson(String str) => Result.fromJson(json.decode(str));

String resultToJson(Result data) => json.encode(data.toJson());

class Result {
  int? id;
  PortOfLoading? portOfLoading;
  String? bookingNum;
  String? containerNum;
  String? sealNum;
  String? ssLine;
  Destination? destination;
  String? epd;
  String? cutOff;
  String? etd;
  String? eta;
  Consingee? consingee;
  Status? status;
  List<Inventory?>? inventories;
  List<Image?>? images;

  Result(
      {this.id,
      this.portOfLoading,
      this.bookingNum,
      this.containerNum,
      this.sealNum,
      this.ssLine,
      this.destination,
      this.epd,
      this.cutOff,
      this.etd,
      this.eta,
      this.consingee,
      this.status,
      this.inventories,
      this.images});

  Result.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    portOfLoading = json['portOfLoading'] != null
        ? PortOfLoading?.fromJson(json['portOfLoading'])
        : null;
    bookingNum = json['bookingNum'];
    containerNum = json['containerNum'];
    sealNum = json['sealNum'];
    ssLine = json['ssLine'];
    destination = json['destination'] != null
        ? Destination?.fromJson(json['destination'])
        : null;
    epd = json['epd'];
    cutOff = json['cutOff'];
    etd = json['etd'];
    eta = json['eta'];
    consingee = json['consingee'] != null
        ? Consingee?.fromJson(json['consingee'])
        : null;
    status = json['status'] != null ? Status?.fromJson(json['status']) : null;
    if (json['inventories'] != null) {
      inventories = <Inventory>[];
      json['inventories'].forEach((v) {
        inventories!.add(Inventory.fromJson(v));
      });
    }
    if (json['images'] != null) {
      images = <Image>[];
      json['images'].forEach((v) {
        images!.add(Image.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['portOfLoading'] = portOfLoading!.toJson();
    data['bookingNum'] = bookingNum;
    data['containerNum'] = containerNum;
    data['sealNum'] = sealNum;
    data['ssLine'] = ssLine;
    data['destination'] = destination!.toJson();
    data['epd'] = epd;
    data['cutOff'] = cutOff;
    data['etd'] = etd;
    data['eta'] = eta;
    data['consingee'] = consingee!.toJson();
    data['status'] = status!.toJson();
    data['inventories'] = inventories != null
        ? inventories!.map((v) => v?.toJson()).toList()
        : null;
    data['images'] =
        images != null ? images!.map((v) => v?.toJson()).toList() : null;
    return data;
  }
}

Bos bosFromJson(String str) => Bos.fromJson(json.decode(str));

String bosToJson(Bos data) => json.encode(data.toJson());

class Bos {
  int? id;
  String? value;

  Bos({this.id, this.value});

  Bos.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['value'] = value;
    return data;
  }
}

BosShipper bosShipperFromJson(String str) =>
    BosShipper.fromJson(json.decode(str));

String bosShipperToJson(BosShipper data) => json.encode(data.toJson());

class BosShipper {
  int? id;
  String? value;

  BosShipper({this.id, this.value});

  BosShipper.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['value'] = value;
    return data;
  }
}

BosType bosTypeFromJson(String str) => BosType.fromJson(json.decode(str));

String bosTypeToJson(BosType data) => json.encode(data.toJson());

class BosType {
  int? id;
  String? value;

  BosType({this.id, this.value});

  BosType.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['value'] = value;
    return data;
  }
}

Charger chargerFromJson(String str) => Charger.fromJson(json.decode(str));

String chargerToJson(Charger data) => json.encode(data.toJson());

class Charger {
  int? id;
  String? value;

  Charger({this.id, this.value});

  Charger.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['value'] = value;
    return data;
  }
}

Consingee consingeeFromJson(String str) => Consingee.fromJson(json.decode(str));

String consingeeToJson(Consingee data) => json.encode(data.toJson());

class Consingee {
  int? id;
  String? value;

  Consingee({this.id, this.value});

  Consingee.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['value'] = value;
    return data;
  }
}

Customer customerFromJson(String str) => Customer.fromJson(json.decode(str));

String customerToJson(Customer data) => json.encode(data.toJson());

class Customer {
  int? id;
  String? fullname;

  Customer({this.id, this.fullname});

  Customer.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullname = json['fullname'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['fullname'] = fullname;
    return data;
  }
}

Destenation destenationFromJson(String str) =>
    Destenation.fromJson(json.decode(str));

String destenationToJson(Destenation data) => json.encode(data.toJson());

class Destenation {
  int? id;
  String? value;

  Destenation({this.id, this.value});

  Destenation.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['value'] = value;
    return data;
  }
}

Destination destinationFromJson(String str) =>
    Destination.fromJson(json.decode(str));

String destinationToJson(Destination data) => json.encode(data.toJson());

class Destination {
  int? id;
  String? value;

  Destination({this.id, this.value});

  Destination.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['value'] = value;
    return data;
  }
}

EnsureStatus ensureStatusFromJson(String str) =>
    EnsureStatus.fromJson(json.decode(str));

String ensureStatusToJson(EnsureStatus data) => json.encode(data.toJson());

class EnsureStatus {
  int? id;
  String? value;

  EnsureStatus({this.id, this.value});

  EnsureStatus.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['value'] = value;
    return data;
  }
}

Facility facilityFromJson(String str) => Facility.fromJson(json.decode(str));

String facilityToJson(Facility data) => json.encode(data.toJson());

class Facility {
  int? id;
  String? value;

  Facility({this.id, this.value});

  Facility.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['value'] = value;
    return data;
  }
}

IsEnsured isEnsuredFromJson(String str) => IsEnsured.fromJson(json.decode(str));

String isEnsuredToJson(IsEnsured data) => json.encode(data.toJson());

class IsEnsured {
  int? id;
  String? value;

  IsEnsured({this.id, this.value});

  IsEnsured.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['value'] = value;
    return data;
  }
}

Image imageFromJson(String str) => Image.fromJson(json.decode(str));

String imageToJson(Image data) => json.encode(data.toJson());

class Image {
  int? id;
  String? url;

  Image({this.id, this.url});

  Image.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    url = json['url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['url'] = url;
    return data;
  }
}

Inventory inventoryFromJson(String str) => Inventory.fromJson(json.decode(str));

String inventoryToJson(Inventory data) => json.encode(data.toJson());

class Inventory {
  int? id;
  Customer? customer;
  String? executedDate;
  String? executedPlace;
  PortOfLoading? portOfLoading;
  Facility? facility;
  String? doc;
  String? vin;
  int? year;
  String? make;
  String? model;
  String? weight;
  String? value;
  String? color;
  String? gasoline;
  String? conenumber;
  bool? key;
  int? keysnumber;
  Title? title;
  Bos? bos;
  String? bosfile;
  BosType? bostype;
  BosShipper? bosshipper;
  bool? sdcard;
  Status? status;
  EnsureStatus? ensurestatus;
  Consingee? consingee;
  Destenation? destenation;
  List<Image?>? images;
  bool? charger;
  List<Video?>? videos;
  IsEnsured? isEnsured;

  Inventory(
      {this.id,
      this.customer,
      this.executedDate,
      this.executedPlace,
      this.portOfLoading,
      this.facility,
      this.doc,
      this.vin,
      this.year,
      this.make,
      this.model,
      this.weight,
      this.value,
      this.color,
      this.gasoline,
      this.conenumber,
      this.key,
      this.keysnumber,
      this.title,
      this.bos,
      this.bosfile,
      this.bostype,
      this.bosshipper,
      this.sdcard,
      this.status,
      this.ensurestatus,
      this.consingee,
      this.destenation,
      this.images,
      this.charger,
      this.videos,
      this.isEnsured});

  Inventory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    customer =
        json['customer'] != null ? Customer?.fromJson(json['customer']) : null;
    executedDate = json['executedDate'];
    executedPlace = json['executedPlace'];
    portOfLoading = json['portOfLoading'] != null
        ? PortOfLoading?.fromJson(json['portOfLoading'])
        : null;
    facility =
        json['facility'] != null ? Facility?.fromJson(json['facility']) : null;
    doc = json['doc'];
    vin = json['vin'];
    year = json['year'];
    make = json['make'];
    model = json['model'];
    weight = json['weight'];
    value = json['value'];
    color = json['color'];
    gasoline = json['gasoline'];
    conenumber = json['cone_number'];
    key = json['key'];
    keysnumber = json['keys_number'];
    title = json['title'] != null ? Title?.fromJson(json['title']) : null;
    bos = json['bos'] != null ? Bos?.fromJson(json['bos']) : null;
    bosfile = json['bos_file'];
    bostype =
        json['bos_type'] != null ? BosType?.fromJson(json['bos_type']) : null;
    bosshipper = json['bos_shipper'] != null
        ? BosShipper?.fromJson(json['bos_shipper'])
        : null;
    sdcard = json['sd_card'];
    status = json['status'] != null ? Status?.fromJson(json['status']) : null;
    ensurestatus = json['ensure_status'] != null
        ? EnsureStatus?.fromJson(json['ensure_status'])
        : null;
    consingee = json['consingee'] != null
        ? Consingee?.fromJson(json['consingee'])
        : null;
    destenation = json['destenation'] != null
        ? Destenation?.fromJson(json['destenation'])
        : null;
    if (json['images'] != null) {
      images = <Image>[];
      json['images'].forEach((v) {
        images!.add(Image.fromJson(v));
      });
    }
    charger = json['charger'];
    if (json['videos'] != null) {
      videos = <Video>[];
      json['videos'].forEach((v) {
        videos!.add(Video.fromJson(v));
      });
    }
    isEnsured = json['isEnsured'] != null
        ? IsEnsured?.fromJson(json['isEnsured'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['customer'] = customer!.toJson();
    data['executedDate'] = executedDate;
    data['executedPlace'] = executedPlace;
    data['portOfLoading'] = portOfLoading!.toJson();
    data['facility'] = facility!.toJson();
    data['doc'] = doc;
    data['vin'] = vin;
    data['year'] = year;
    data['make'] = make;
    data['model'] = model;
    data['weight'] = weight;
    data['value'] = value;
    data['color'] = color;
    data['gasoline'] = gasoline;
    data['cone_number'] = conenumber;
    data['key'] = key;
    data['keys_number'] = keysnumber;
    data['title'] = title!.toJson();
    data['bos'] = bos!.toJson();
    data['bos_file'] = bosfile;
    data['bos_type'] = bostype!.toJson();
    data['bos_shipper'] = bosshipper!.toJson();
    data['sd_card'] = sdcard;
    data['status'] = status!.toJson();
    data['ensure_status'] = ensurestatus!.toJson();
    data['consingee'] = consingee!.toJson();
    data['destenation'] = destenation!.toJson();
    data['images'] =
        images != null ? images!.map((v) => v?.toJson()).toList() : null;
    data['charger'] = charger;
    data['videos'] =
        videos != null ? videos!.map((v) => v?.toJson()).toList() : null;
    data['isEnsured'] = isEnsured!.toJson();
    return data;
  }
}

Key keyFromJson(String str) => Key.fromJson(json.decode(str));

String keyToJson(Key data) => json.encode(data.toJson());

class Key {
  int? id;
  String? value;

  Key({this.id, this.value});

  Key.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['value'] = value;
    return data;
  }
}

PortOfLoading portOfLoadingFromJson(String str) =>
    PortOfLoading.fromJson(json.decode(str));

String portOfLoadingToJson(PortOfLoading data) => json.encode(data.toJson());

class PortOfLoading {
  int? id;
  String? value;

  PortOfLoading({this.id, this.value});

  PortOfLoading.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['value'] = value;
    return data;
  }
}

SdCard sdCardFromJson(String str) => SdCard.fromJson(json.decode(str));

String sdCardToJson(SdCard data) => json.encode(data.toJson());

class SdCard {
  int? id;
  String? value;

  SdCard({this.id, this.value});

  SdCard.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['value'] = value;
    return data;
  }
}

Status statusFromJson(String str) => Status.fromJson(json.decode(str));

String statusToJson(Status data) => json.encode(data.toJson());

class Status {
  int? id;
  String? value;

  Status({this.id, this.value});

  Status.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['value'] = value;
    return data;
  }
}

Title titleFromJson(String str) => Title.fromJson(json.decode(str));

String titleToJson(Title data) => json.encode(data.toJson());

class Title {
  Title? title;
  TitleShipper? titleshipper;
  String? titlenumber;
  TitleState? titlestate;
  String? titlescan;
  String? titlereceivedate;
  String? titlereceivetrackingnumber;
  int? id;
  String? value;

  Title(
      {this.title,
      this.titleshipper,
      this.titlenumber,
      this.titlestate,
      this.titlescan,
      this.titlereceivedate,
      this.titlereceivetrackingnumber,
      this.id,
      this.value});

  Title.fromJson(Map<String, dynamic> json) {
    title = json['title'] != null ? Title?.fromJson(json['title']) : null;
    titleshipper = json['title_shipper'] != null
        ? TitleShipper?.fromJson(json['title_shipper'])
        : null;
    titlenumber = json['title_number'];
    titlestate = json['title_state'] != null
        ? TitleState?.fromJson(json['title_state'])
        : null;
    titlescan = json['title_scan'];
    titlereceivedate = json['title_receive_date'];
    titlereceivetrackingnumber = json['title_receive_tracking_number'];
    id = json['id'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['title'] = title!.toJson();
    data['title_shipper'] = titleshipper!.toJson();
    data['title_number'] = titlenumber;
    data['title_state'] = titlestate!.toJson();
    data['title_scan'] = titlescan;
    data['title_receive_date'] = titlereceivedate;
    data['title_receive_tracking_number'] = titlereceivetrackingnumber;
    data['id'] = id;
    data['value'] = value;
    return data;
  }
}

TitleShipper titleShipperFromJson(String str) =>
    TitleShipper.fromJson(json.decode(str));

String titleShipperToJson(TitleShipper data) => json.encode(data.toJson());

class TitleShipper {
  int? id;
  String? value;

  TitleShipper({this.id, this.value});

  TitleShipper.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['value'] = value;
    return data;
  }
}

TitleState titleStateFromJson(String str) =>
    TitleState.fromJson(json.decode(str));

String titleStateToJson(TitleState data) => json.encode(data.toJson());

class TitleState {
  int? id;
  String? value;

  TitleState({this.id, this.value});

  TitleState.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['value'] = value;
    return data;
  }
}

Video videoFromJson(String str) => Video.fromJson(json.decode(str));

String videoToJson(Video data) => json.encode(data.toJson());

class Video {
  int? id;
  String? url;

  Video({this.id, this.url});

  Video.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    url = json['url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['url'] = url;
    return data;
  }
}
