import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:ishipuserapp/data/models/auth/logout_resp.dart';
import 'package:ishipuserapp/data/models/inventory/buyers_resp.dart';
import 'package:ishipuserapp/data/models/inventory/customer_resp.dart';
import 'package:ishipuserapp/data/models/inventory/inventory_create_resp.dart';
import 'package:ishipuserapp/data/models/inventory/inventory_resp.dart';
import 'package:ishipuserapp/data/models/inventory/loading-facilities_resp.dart';
import 'package:ishipuserapp/data/models/inventory/shippers_resp.dart';
import 'package:ishipuserapp/data/models/inventory/title-states_resp.dart';
import 'package:ishipuserapp/data/models/inventory/usppi_resp.dart';
import 'package:ishipuserapp/data/models/inventory/vin_data_resp.dart';
import 'package:ishipuserapp/data/models/personal_info/personal_info_resp.dart';
import 'package:path_provider/path_provider.dart';

import '../data/models/auth/Login_resp.dart';
import '../data/models/container/container_details_resp.dart';
import '../data/models/container/container_resp.dart';
import '../data/models/container/delete_image_resp.dart';
import '../data/models/inventory/add_image_to_inventory_resp.dart';
import '../data/models/inventory/color_resp.dart';
import '../data/models/inventory/cone_color_resp.dart';
import '../data/models/inventory/delete_image_resp.dart';
import '../data/models/inventory/inventory_details_resp.dart';
import '../data/models/inventory/invoice_details_resp.dart';
import '../data/models/inventory/invoice_resp.dart';
import '../data/models/inventory/inwarehouse_resp.dart';
import '../data/models/inventory/memo_colors.dart';
import '../data/models/inventory/memos_resp.dart';
import '../data/models/inventory/shipment_details_resp.dart';
import '../data/models/inventory/shipment_resp.dart';
import '../data/models/inventory/status_resp.dart';
import 'errors.dart';

class ApiDeserializer<R> {
  final dynamic rawJson;

  ApiDeserializer({required this.rawJson});

  dynamic deserialize() {
    try {
      switch (R) {
        case String:
          return rawJson;
        case const (List<StatusCount>):
          List<dynamic> jsonData = jsonDecode(rawJson);
          List<StatusCount> statusCounts = jsonData
              .map((json) => StatusCount.fromJson(json as Map<String, dynamic>))
              .toList();
          return statusCounts;
        case const (Map<dynamic, dynamic>):
          return jsonDecode(rawJson);
        case LoginResp:
          return loginRespFromJson(rawJson);
        case PersonalInfo:
          return personalInfoFromJson(rawJson);
        case LogoutResp:
          return logoutRespFromJson(rawJson);
        case InventoryResp:
          return inventoryRespFromJson(rawJson);
        case ShipmentResp:
          return shipmentRespFromJson(rawJson);
        case InvoiceResp:
          return invoiceRespFromJson(rawJson);
        case MemosResp:
          return memosRespFromJson(rawJson);
        case InventoryCreateResp:
          return inventoryCreateRespFromJson(rawJson);
        case CustomerResp:
          return customerRespFromJson(rawJson);
        case InwarehouseResp:
          return inwarehouseRespFromJson(rawJson);
        case ColorResp:
          return colorRespFromJson(rawJson);
        case VinDataResp:
          return vinDataRespFromJson(rawJson);
        case TitleStatesResp:
          return titleStatesRespFromJson(rawJson);
        case LoadingFacilitiesResp:
          return loadingFacilitiesRespFromJson(rawJson);
        case ShippersResp:
          return shippersRespFromJson(rawJson);
        case BuyersResp:
          return buyersRespFromJson(rawJson);
        case UsppiResp:
          return usppiRespFromJson(rawJson);
        case ConeColorResp:
          return coneColorRespFromJson(rawJson);
        case InventoryDetailsResp:
          return inventoryDetailsRespFromJson(rawJson);
        case InvoiceDetailsResp:
          return invoiceDetailsRespFromJson(rawJson);
        case ShipmentDetailsResp:
          return shipmentDetailsRespFromJson(rawJson);
        case AddImageToInventoryResp:
          return addImageToInventoryRespFromJson(rawJson);
        case ContainerResp:
          return containerRespFromJson(rawJson);
        case ContainerDetailsResp:
          return containerDetailsRespFromJson(rawJson);
        case DeleteImageResp:
          return deleteImageRespFromJson(rawJson);
        case DeleteImageContainerResp:
          return deleteImageContainerRespFromJson(rawJson);
        case StatusCount:
          return statusCountRespFromJson(rawJson);

        default:
          throw PlatformException(code: '', message: 'can not found response');
      }
    } on Error catch (e, s) {
      print(e.toString());
      print(s.toString());
      throw ParsingException(
        message: e.toString(),
        stack: s.toString(),
      );
    }
  }
}
