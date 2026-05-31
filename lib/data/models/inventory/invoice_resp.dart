import 'dart:convert';

InvoiceResp invoiceRespFromJson(String str) =>
    InvoiceResp.fromJson(json.decode(str));

String invoiceRespToJson(InvoiceResp data) => json.encode(data.toJson());

class InvoiceResp {
  InvoiceResp({
    required this.result,
    required this.isOk,
    required this.message,
  });

  final Result? result;
  final bool? isOk;
  final Message? message;

  factory InvoiceResp.fromJson(Map<String, dynamic> json) {
    return InvoiceResp(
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
    required this.openInvoices,
    required this.closedInvoices,
    required this.list,
  });

  final int? openInvoices;
  final int? closedInvoices;
  final List<ListElement> list;

  factory Result.fromJson(Map<String, dynamic> json) {
    return Result(
      openInvoices: json["open_invoices"],
      closedInvoices: json["closed_invoices"],
      list: json["list"] == null
          ? []
          : List<ListElement>.from(
              json["list"]!.map((x) => ListElement.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "open_invoices": openInvoices,
        "closed_invoices": closedInvoices,
        "list": list.map((x) => x?.toJson()).toList(),
      };

  @override
  String toString() {
    return "$openInvoices, $closedInvoices, $list, ";
  }
}

class ListElement {
  ListElement({
    required this.id,
    required this.shipment,
    required this.cargoDescription,
    required this.dueDate,
    required this.invoiceDate,
    required this.billTo,
    required this.account,
    required this.total,
    required this.balance,
    required this.quotations,
    required this.status,
    required this.docs,
  });

  final int? id;
  final Shipment? shipment;
  final CargoDescription? cargoDescription;
  final DateTime? dueDate;
  final DateTime? invoiceDate;
  final String? billTo;
  final Account? account;
  final double? total;
  final double? balance;
  final List<Quotation> quotations;
  final Account? status;
  final List<dynamic> docs;

  factory ListElement.fromJson(Map<String, dynamic> json) {
    return ListElement(
      id: json["id"],
      shipment:
          json["shipment"] == null ? null : Shipment.fromJson(json["shipment"]),
      cargoDescription: json["cargo_description"] == null
          ? null
          : CargoDescription.fromJson(json["cargo_description"]),
      dueDate: DateTime.tryParse(json["due_date"] ?? ""),
      invoiceDate: DateTime.tryParse(json["invoice_date"] ?? ""),
      billTo: json["bill_to "],
      account:
          json["account"] == null ? null : Account.fromJson(json["account"]),
      total: (json["total"] as num?)?.toDouble(),
      balance: (json["balance"] as num?)?.toDouble(),
      quotations: json["quotations"] == null
          ? []
          : List<Quotation>.from(
              json["quotations"]!.map((x) => Quotation.fromJson(x))),
      status: json["status"] == null ? null : Account.fromJson(json["status"]),
      docs: json["docs"] == null
          ? []
          : List<dynamic>.from(json["docs"]!.map((x) => x)),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "shipment": shipment?.toJson(),
        "cargo_description": cargoDescription?.toJson(),
        "due_date": dueDate?.toIso8601String(),
        "invoice_date": invoiceDate?.toIso8601String(),
        "bill_to ": billTo,
        "account": account?.toJson(),
        "total": total,
        "balance": balance,
        "quotations": quotations.map((x) => x?.toJson()).toList(),
        "status": status?.toJson(),
        "docs": docs.map((x) => x).toList(),
      };

  @override
  String toString() {
    return "$id, $shipment, $cargoDescription, $dueDate, $invoiceDate, $billTo, $account, $total, $balance, $quotations, $status, $docs, ";
  }
}

class Account {
  Account({
    required this.id,
    required this.value,
    required this.color,
  });

  final int? id;
  final String? value;
  final String? color;

  factory Account.fromJson(Map<String, dynamic> json) {
    return Account(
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

class CargoDescription {
  CargoDescription({
    required this.id,
    required this.consolidation,
    required this.user,
    required this.shipmentInventories,
  });

  final int? id;
  final int? consolidation;
  final String? user;
  final List<ShipmentInventory> shipmentInventories;

  factory CargoDescription.fromJson(Map<String, dynamic> json) {
    return CargoDescription(
      id: json["id"],
      consolidation: json["consolidation"],
      user: json["user "],
      shipmentInventories: json["shipment_inventories"] == null
          ? []
          : List<ShipmentInventory>.from(json["shipment_inventories"]!
              .map((x) => ShipmentInventory.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "consolidation": consolidation,
        "user ": user,
        "shipment_inventories":
            shipmentInventories.map((x) => x?.toJson()).toList(),
      };

  @override
  String toString() {
    return "$id, $consolidation, $user, $shipmentInventories, ";
  }
}

class ShipmentInventory {
  ShipmentInventory({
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

  factory ShipmentInventory.fromJson(Map<String, dynamic> json) {
    return ShipmentInventory(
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

class Quotation {
  Quotation({
    required this.quotationId,
    required this.rateNum,
    required this.description,
    required this.amount,
  });

  final int? quotationId;
  final String? rateNum;
  final String? description;
  final double? amount;

  factory Quotation.fromJson(Map<String, dynamic> json) {
    return Quotation(
      quotationId: json["quotation_id"],
      rateNum: json["rate_num"],
      description: json["description"],
      amount: (json["amount"] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        "quotation_id": quotationId,
        "rate_num": rateNum,
        "description": description,
        "amount": amount,
      };

  @override
  String toString() {
    return "$quotationId, $rateNum, $description, $amount, ";
  }
}

class Shipment {
  Shipment({
    required this.id,
    required this.idRefNum,
    required this.booking,
    required this.number,
    required this.sealNum,
  });

  final int? id;
  final String? idRefNum;
  final String? booking;
  final String? number;
  final String? sealNum;

  factory Shipment.fromJson(Map<String, dynamic> json) {
    return Shipment(
      id: json["id"],
      idRefNum: json["id_ref_num"],
      booking: json["booking "],
      number: json["number"],
      sealNum: json["seal_num"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "id_ref_num": idRefNum,
        "booking ": booking,
        "number": number,
        "seal_num": sealNum,
      };

  @override
  String toString() {
    return "$id, $idRefNum, $booking, $number, $sealNum, ";
  }
}
