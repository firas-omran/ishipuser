import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:ishipuserapp/data/models/auth/logout_resp.dart';
import 'package:ishipuserapp/data/models/container/container_resp.dart';
import 'package:ishipuserapp/data/models/inventory/customer_resp.dart';
import 'package:ishipuserapp/data/models/inventory/inventory_create_resp.dart';
import 'package:ishipuserapp/data/models/inventory/inventory_resp.dart';
import 'package:ishipuserapp/data/models/inventory/invoice_resp.dart';
import 'package:ishipuserapp/data/models/inventory/inwarehouse_resp.dart';

import '../controllers/app_configuration.dart';
import '../controllers/app_storage.dart';
import '../data/models/auth/Login_resp.dart';
import '../data/models/container/container_details_resp.dart';
import '../data/models/container/delete_image_resp.dart';
import '../data/models/inventory/add_image_to_inventory_resp.dart';
import '../data/models/inventory/buyers_resp.dart';
import '../data/models/inventory/color_resp.dart';
import '../data/models/inventory/cone_color_resp.dart';
import '../data/models/inventory/delete_image_resp.dart';
import '../data/models/inventory/inventory_details_resp.dart';
import '../data/models/inventory/invoice_details_resp.dart';
import '../data/models/inventory/loading-facilities_resp.dart';
import '../data/models/inventory/memo_colors.dart';
import '../data/models/inventory/memos_resp.dart';
import '../data/models/inventory/shipment_details_resp.dart';
import '../data/models/inventory/shipment_resp.dart';
import '../data/models/inventory/shippers_resp.dart';
import '../data/models/inventory/status_resp.dart';
import '../data/models/inventory/title-states_resp.dart';
import '../data/models/inventory/usppi_resp.dart';
import '../data/models/inventory/vin_data_resp.dart';
import '../data/models/personal_info/personal_info_resp.dart';
import '../res/constants.dart';
import 'api_deserializer.dart';
import 'errors.dart';

ApiAdmin apiAdmin = Get.find();

class ApiAdmin extends GetxService {
  String? _token;

  final String baseURL = AppConfigurations.BaseUrl;

  ApiAdmin();

  String? get token => _token;

  set setToken(String? token) {
    _token = token;
    _saveToken();
  }

  Map<String, String> head() {
    var headers = {
      ...AppConfigurations.BaseHeaders,
      "Authorization": "Bearer $_token",
    };
    return headers;
  }

  Future<R?> invokeApi<R>(String path,
      {HttpRequestType requestType = HttpRequestType.get,
      Map<String, String>? headers,
      Object? body,
      bool getFile = false,
      bool withOutFile = true,
      String? pathFileTitle,
      String? pathFileBos}) async {
    final Uri url = Uri.parse('$baseURL$path');
    var response;
    print(url);
    try {
      if (requestType == HttpRequestType.get) {
        response = await http.get(url, headers: headers ?? head());
        if (getFile) return response;
      } else if (requestType == HttpRequestType.post) {
        if (withOutFile) {
          response = await http.post(url,
              headers: headers ?? head(), body: body ?? {});
        } else {
          var request = http.MultipartRequest('POST', Uri.parse('${url}'));
          if (body is Map<String, dynamic>) {
            body.forEach((key, value) {
              request.fields[key] = value.toString();
            });
          } else {
            throw Exception(
                "Invalid body type. Expected a Map<String, dynamic>.");
          }
          request.headers.addAll(headers!);
          // Adding the first file
          if (pathFileTitle != null && pathFileTitle.isNotEmpty) {
            request.files.add(await http.MultipartFile.fromPath(
              'title_scan', // This is the name of the field for the first file
              pathFileTitle!, // The local path to the first file
            ));
          }
          // Adding the second file
          if (pathFileBos != null && pathFileBos.isNotEmpty) {
            request.files.add(await http.MultipartFile.fromPath(
              'bos_file', // This is the name of the field for the second file
              pathFileBos!, // The local path to the second file
            ));
          }
          // Send the request
          var streamedResponse = await request.send();
          response = await http.Response.fromStream(streamedResponse);
          //response = await request.send();
        }
      }
      switch (R) {
        case const (List<StatusCount>):
          break;
        case const (Map<dynamic, dynamic>):
          if (json.decode(response.body).containsKey("isOk") &&
              json.decode(response.body).containsKey("result")) {
            if (json.decode(response.body)["isOk"] == false) {
              if (json.decode(response.body)["message"]["content"] ==
                  "Missing data!") {
                throw MissingDataException(message: "Missing data!");
              }
              throw ServerException(
                  message: json.decode(response.body)["message"]["content"]);
            }

            if (json.decode(response.body)["result"]["resultCode"] != 1) {
              throw WorngDataException(
                  message: json.decode(response.body)["result"]["resultText"]);
            }
          }
        case String:
          break;
        case LoginResp:
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Missing data!") {
              throw MissingDataException(message: "Missing data!");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }
          if (json.decode(response.body)["result"]["resultCode"] != 1) {
            throw WorngDataException(
                message: json.decode(response.body)["result"]["resultText"]);
          }
        case PersonalInfo:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Login Required") {
              throw MissingDataException(message: "Login Required");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }
        case LogoutResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Not Authorized") {
              throw MissingDataException(message: "Not Authorized");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }
        case InventoryResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Not Authorized") {
              throw MissingDataException(message: "Login Required");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }

        case ShipmentResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Not Authorized") {
              throw MissingDataException(message: "Login Required");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }
        case InvoiceResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Not Authorized") {
              throw MissingDataException(message: "Login Required");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }
        case MemosResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Not Authorized") {
              throw MissingDataException(message: "Login Required");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }
        case InventoryCreateResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Login Required") {
              throw MissingDataException(message: "Login Required");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }
        case CustomerResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }

        case InwarehouseResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }

        case ColorResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Login Required") {
              throw MissingDataException(message: "Login Required");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }

        case VinDataResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Login Required") {
              throw MissingDataException(message: "Login Required");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }

        case TitleStatesResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Login Required") {
              throw MissingDataException(message: "Login Required");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }
        case LoadingFacilitiesResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Login Required") {
              throw MissingDataException(message: "Login Required");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }
        case ShippersResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Login Required") {
              throw MissingDataException(message: "Login Required");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }
        case BuyersResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Login Required") {
              throw MissingDataException(message: "Login Required");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }
        case UsppiResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Login Required") {
              throw MissingDataException(message: "Login Required");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }

        case ConeColorResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Login Required") {
              throw MissingDataException(message: "Login Required");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }

        case InventoryDetailsResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Login Required") {
              throw MissingDataException(message: "Login Required");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }
        case InvoiceDetailsResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Login Required") {
              throw MissingDataException(message: "Login Required");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }

        case ShipmentDetailsResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Login Required") {
              throw MissingDataException(message: "Login Required");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }

        case AddImageToInventoryResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Login Required") {
              throw MissingDataException(message: "Login Required");
            }
            if (json.decode(response.body)["message"]["content"] ==
                "No File Sent!") {
              throw MissingDataException(message: "No File Sent!");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }

        case ContainerResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Login Required") {
              throw MissingDataException(message: "Login Required");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }

        case ContainerDetailsResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Login Required") {
              throw MissingDataException(message: "Login Required");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }

        case DeleteImageResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Login Required") {
              throw MissingDataException(message: "Login Required");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }

        case DeleteImageContainerResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Login Required") {
              throw MissingDataException(message: "Login Required");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }

        default:
          throw PlatformException(code: '', message: 'can not found response');
      }
      return ApiDeserializer<R>(rawJson: response.body).deserialize() as R;
    } catch (e, s) {
      print(e.toString());
      throw e;
    }
  }

/*
  Future<R?> invokeFileApi<R>(
      String path, {
        Map<String, String>? headers,
        Map<String, dynamic>? body,
        String? title_scan_path,
        String? bos_file_path,
      }) async {
    final Uri url = Uri.parse('$baseURL$path');
    var response;
    try {
      var request = http.MultipartRequest('POST', url);
      request.headers.addAll(headers ?? head());
      if (title_scan_path!='') {
        request.files.add(await http.MultipartFile.fromPath(
          'title_scan', title_scan_path!,
        ));
      }
      if (bos_file_path!='') {
        // Add the second PDF file
        request.files.add(await http.MultipartFile.fromPath(
          'bos_file', bos_file_path!,
          //contentType: MediaType('application', 'pdf'),
        ));
      }

      // Add additional fields
      body?.forEach((key, value) {
        request.fields[key] = value.toString(); // Adding key-value pairs
      });

      var responseDate = await request.send();

      // Convert the stream response to a string
      response = await responseDate.stream.bytesToString();
      switch (R) {

        case InventoryCreateResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Login Required") {
              throw MissingDataException(message: "Login Required");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }

        case AddImageToInventoryResp:
          if (json.decode(response.body) == "You are not authorized") {
            throw MissingDataException(message: "Login Required");
          }
          if (json.decode(response.body)["isOk"] == false) {
            if (json.decode(response.body)["message"]["content"] ==
                "Login Required") {
              throw MissingDataException(message: "Login Required");
            }
            if (json.decode(response.body)["message"]["content"] ==
                "No File Sent!") {
              throw MissingDataException(message: "No File Sent!");
            }
            throw ServerException(
                message: json.decode(response.body)["message"]["content"]);
          }
        default:
          throw PlatformException(code: '', message: 'can not found response');
      }
      return ApiDeserializer<R>(rawJson: response.body).deserialize() as R;
    } catch (e, s) {
      print(e.toString());
      throw e;
    }
  }
  */
  Future<void> loadToken() async {
    this._token = appStorage.getString(Constants.tokenKey);
  }

  Future<void> removeToken() async {
    _token = null;
    appStorage.remove(Constants.tokenKey);
  }

  void _saveToken() async {
    if (this._token != null) {
      appStorage.putString(Constants.tokenKey, this._token!);
    }
  }
}

enum HttpRequestType {
  get,
  post,
}
