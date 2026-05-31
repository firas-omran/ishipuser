import 'dart:io';

import 'package:get/get.dart';
import 'package:ishipuserapp/data/models/inventory/buyers_resp.dart';
import 'package:ishipuserapp/data/models/inventory/cone_color_resp.dart';
import 'package:ishipuserapp/data/models/inventory/customer_resp.dart';
import 'package:ishipuserapp/data/models/inventory/inventory_resp.dart';
import 'package:ishipuserapp/data/models/inventory/invoice_resp.dart';
import 'package:ishipuserapp/data/models/inventory/inwarehouse_resp.dart';
import 'package:ishipuserapp/data/models/inventory/title-states_resp.dart';
import 'package:ishipuserapp/data/models/inventory/usppi_resp.dart';
import 'package:ishipuserapp/data/models/inventory/vin_data_resp.dart';
import 'package:path_provider/path_provider.dart';

import '../../api/api_admin.dart';
import '../../api/error_handler.dart';
import '../models/inventory/add_image_to_inventory_resp.dart';
import '../models/inventory/color_resp.dart';
import '../models/inventory/delete_image_resp.dart';
import '../models/inventory/inventory_create_resp.dart';
import '../models/inventory/inventory_details_resp.dart';
import '../models/inventory/invoice_details_resp.dart';
import '../models/inventory/memo_colors.dart';
import '../models/inventory/memos_resp.dart';
import '../models/inventory/shipment_details_resp.dart';
import '../models/inventory/shipment_resp.dart';
import '../models/inventory/shippers_resp.dart';
import '../models/inventory/status_resp.dart';

InventoryRepository inventoryRepository = Get.find();

class InventoryRepository extends GetxService {
  InventoryRepository();

  Future<InventoryResp?> getInventory(token) async {
    final String path = 'inventory/index?status=1';
    InventoryResp? inventoryResp;
    try {
      inventoryResp = await apiAdmin.invokeApi<InventoryResp>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/json',
          'bearerAuth': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return inventoryResp;
  }

  Future<InventoryResp?> searchInventory(
      token, querySearch, page, pageSize, status) async {
    final String path =
        'inventory/list?pagesize=$pageSize&page=$page&search=$querySearch&status=$status';

    InventoryResp? inventoryResp;
    try {
      inventoryResp = await apiAdmin.invokeApi<InventoryResp>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return inventoryResp;
  }

  Future<ShipmentResp?> searchShipment(
      token, querySearch, page, pageSize, status) async {
    final String path =
        'shipment/list?pagesize=$pageSize&page=$page&search=$querySearch&status=$status';

    ShipmentResp? shipmentResp;
    try {
      shipmentResp = await apiAdmin.invokeApi<ShipmentResp>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return shipmentResp;
  }

  Future<InvoiceResp?> searchInvoice(
      token, querySearch, page, pageSize, status) async {
    final String path =
        'invoice/list?pagesize=$pageSize&page=$page&search=$querySearch&status=$status';

    InvoiceResp? invoiceResp;
    try {
      invoiceResp = await apiAdmin.invokeApi<InvoiceResp>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return invoiceResp;
  }

  Future<MemosResp?> searchMemos(
      token, querySearch, page, pageSize, type) async {
    final String path =
        'memo/list?pagesize=$pageSize&page=$page&search=$querySearch&type=$type';

    MemosResp? memosResp;
    try {
      memosResp = await apiAdmin.invokeApi<MemosResp>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return memosResp;
  }

  Future<MemosResp?> getActiveMemos(token) async {
    final String path = 'memo/active-memos';

    MemosResp? memosResp;
    try {
      memosResp = await apiAdmin.invokeApi<MemosResp>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return memosResp;
  }

  Future<Map<dynamic, dynamic>?> getMemosTypes(token) async {
    final String path = 'setting/memo-types';

    Map<dynamic, dynamic>? memosTypes;
    try {
      memosTypes = await apiAdmin.invokeApi<Map<dynamic, dynamic>>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return memosTypes;
  }

  Future<Map<String, MemosColorResp>?> getMemosColor(token) async {
    final String path = 'setting/default-colors';

    Map<String, MemosColorResp> memosColorResp = {};
    try {
      final Map<dynamic, dynamic>? response =
          await apiAdmin.invokeApi<Map<dynamic, dynamic>>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': token,
        },
      );
      response?.forEach((key, value) {
        memosColorResp[key] =
            MemosColorResp.fromJson(value as Map<String, dynamic>);
      });
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return memosColorResp;
  }

  /*
  Future<InventoryResp?> getDetailsCar(token,idCar) async {
    final String path = 'inventory/details?id=$idCar';
    InventoryResp? inventoryResp;
    try {
      inventoryResp = await apiAdmin.invokeApi<InventoryResp>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/json',
          'bearerAuth': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return inventoryResp;
  }
   */

/*
  Future<InventoryCreateResp?> createInventory({
    required token,
    required int? port_of_loading_id,
    required String? vin,
    required String? year,
    required String? make,
    required String? model,
    required String? color,
    required String? gasoline,
    required String? cone_number,
    required int? cone_color,
    required String? value,
    required String? weight,
    required int? key,
    required int? keys_number,
    required int? customer_id,
    required int? title,
    required int? title_shipper,
    required String? title_number,
    required String? title_state,
    required String? title_receive_date,
    required String? title_receive_tracking_number,
    required int? bos,
    required int? bos_type,
    required String? bos_shipper,
    required int? sd_card,
    required int? charger,
    required String? title_scan,
    required String? bos_file,
  }) async {
    final String path = 'inventory/create';
    InventoryCreateResp? inventoryCreateResponse;
    try {
      inventoryCreateResponse = await apiAdmin.invokeApi<InventoryCreateResp>(
        path,
        requestType: HttpRequestType.post,
        body: {
          'port_of_loading_id': port_of_loading_id.toString(),
          'vin': vin.toString(),
          'year': year.toString(),
          'make': make.toString(),
          'model': model.toString(),
          'color': color.toString(),
          'gasoline': gasoline.toString(),
          'cone_number': cone_number.toString(),
          'cone_color': cone_color.toString(),
          'weight': weight.toString(),
          'value': value.toString(),
          'key': key.toString(),
          'keys_number': keys_number.toString(),
          'customer_id': customer_id.toString(),
          'title': title.toString(),
          'title_shipper': title_shipper.toString(),
          'title_number': title_number.toString(),
          'title_state': title_state.toString(),
          'title_receive_date': title_receive_date.toString(),
          'title_receive_tracking_number': title_receive_tracking_number.toString(),
          'bos': bos.toString(),
          'bos_type': bos_type.toString(),
          'bos_shipper': bos_shipper.toString(),
          'sd_card': sd_card,
          'charger': charger,
          'title_scan': title_scan.toString(),
          'bos_file': bos_file.toString(),
        },
        headers: {
          'Content-Type': 'application/json',
          'bearerAuth': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return inventoryCreateResponse;
  }
*/

  Future<InventoryCreateResp?> createInventory({
    required token,
    required int? warehouse_id,
    required int? user_id,
    required String? vin,
    required String? year,
    required String? make,
    required String? model,
    required String? color,
    required int? type,
    required int? keys_included,
    required int? engine_type,
    required String? notes,
    required int? status,
    required int? title,
    required int? self_propelled,
  }) async {
    final String path = 'inventory/create';
    InventoryCreateResp? inventoryCreateResponse;
    try {
      inventoryCreateResponse = await apiAdmin.invokeApi<InventoryCreateResp>(
        path,
        requestType: HttpRequestType.post,
        body: {
          'user_id': user_id.toString(),
          'warehouse_id': warehouse_id.toString(),
          'vin': vin.toString(),
          'year': year.toString(),
          'make': make.toString(),
          'model': model.toString(),
          'color': color.toString(),
          'keys_included': keys_included.toString(),
          'title': title.toString(),
          'self_propelled': self_propelled.toString(),
          'status': status.toString(),
          'engine_type': engine_type.toString(),
          'notes': notes.toString(),
        },
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return inventoryCreateResponse;
  }

/*
  Future<InventoryCreateResp?> updateInventory({
    required token,
    required idCar,
    required int? port_of_loading_id,
    required String? vin,
    required String? year,
    required String? make,
    required String? model,
    required String? color,
    required String? gasoline,
    required String? cone_number,
    required int? cone_color,
    required String? value,
    required String? weight,
    required int? key,
    required int? keys_number,
    required int? customer_id,
    required int? title,
    required int? title_shipper,
    required String? title_number,
    required String? title_state,
    required String? title_receive_date,
    required String? title_receive_tracking_number,
    required int? bos,
    required int? bos_type,
    required String? bos_shipper,
    required int? sd_card,
    required int? charger,
    required String? title_scan,
    required String? bos_file,
  }) async {
    final String path = 'inventory/update';
    InventoryCreateResp? inventoryCreateResponse;

    try {
      inventoryCreateResponse = await apiAdmin.invokeApi<InventoryCreateResp>(
        path,
        requestType: HttpRequestType.post,
        body: {
          'id': idCar,
          'port_of_loading_id': port_of_loading_id,
          'vin': vin,
          'year': year,
          'make': make,
          'model': model,
          'color': color,
          'gasoline': gasoline,
          'cone_number': cone_number,
          'cone_color': cone_color,
          'weight': weight,
          'value': value,
          'key': key,
          'keys_number': keys_number,
          'customer_id': customer_id,
          'title': title,
          'title_shipper': title_shipper,
          'title_number': title_number,
          'title_state': title_state,
          'title_receive_date': title_receive_date,
          'title_receive_tracking_number': title_receive_tracking_number,
          'bos': bos,
          'bos_type': bos_type,
          'bos_shipper': bos_shipper,
          'sd_card': sd_card,
          'charger': charger,
          'title_scan': title_scan,
          'bos_file': bos_file,
        },
        headers: {
          'Content-Type': 'application/json',
          'bearerAuth': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return inventoryCreateResponse;
  }
*/

  Future<InventoryCreateResp?> updateInventory({
    required token,
    required idCar,
    required int? port_of_loading_id,
    required String? vin,
    required String? year,
    required String? make,
    required String? model,
    required String? color,
    required String? gasoline,
    required String? cone_number,
    required int? cone_color,
    required String? value,
    required String? weight,
    required int? key,
    required int? keys_number,
    required int? customer_id,
    required int? title,
    required int? title_shipper,
    required String? title_number,
    required String? title_state,
    required String? title_receive_date,
    required String? title_receive_tracking_number,
    required int? bos,
    required int? bos_type,
    required String? bos_shipper,
    required int? sd_card,
    required int? charger,
    required String? title_scan,
    required String? bos_file,
  }) async {
    final String path = 'inventory/update';
    InventoryCreateResp? inventoryCreateResponse;

    try {
      inventoryCreateResponse = await apiAdmin.invokeApi<InventoryCreateResp>(
        path,
        requestType: HttpRequestType.post,
        withOutFile: false,
        body: {
          'id': idCar.toString(),
          'port_of_loading_id': port_of_loading_id.toString(),
          'vin': vin.toString(),
          'year': year.toString(),
          'make': make.toString(),
          'model': model.toString(),
          'color': color.toString(),
          'gasoline': gasoline.toString(),
          'cone_number': cone_number.toString(),
          'cone_color': cone_color.toString(),
          'weight': weight.toString(),
          'value': value.toString(),
          'key': key.toString(),
          'keys_number': keys_number.toString(),
          'customer_id': customer_id.toString(),
          'title': title.toString(),
          'title_shipper': title_shipper.toString(),
          'title_number': title_number.toString(),
          'title_state': title_state.toString(),
          'title_receive_date': title_receive_date.toString(),
          'title_receive_tracking_number':
              title_receive_tracking_number.toString(),
          'bos': bos.toString(),
          'bos_type': bos_type.toString(),
          'bos_shipper': bos_shipper.toString(),
          'sd_card': sd_card.toString(),
          'charger': charger.toString(),
        },
        headers: {
          'Content-Type': 'application/json',
          'bearerAuth': token,
        },
        pathFileBos: bos_file,
        pathFileTitle: title_scan,
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return inventoryCreateResponse;
  }

  Future<InventoryDetailsResp?> detailsInventory({
    required token,
    required int inventoryId,
  }) async {
    final String path = 'inventory/details?id=$inventoryId';
    print(path);
    InventoryDetailsResp? inventoryDetailsResponse;
    try {
      inventoryDetailsResponse = await apiAdmin.invokeApi<InventoryDetailsResp>(
        path,
        requestType: HttpRequestType.get,
        body: {
          'id': inventoryId,
        },
        headers: {
          'Content-Type': 'application/json',
          'Authorization': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return inventoryDetailsResponse;
  }

  Future<ShipmentDetailsResp?> detailsShipment({
    required token,
    required int shipmentId,
  }) async {
    final String path = 'shipment/details?id=$shipmentId';
    print(path);
    ShipmentDetailsResp? shipmentDetailsResponse;
    try {
      shipmentDetailsResponse = await apiAdmin.invokeApi<ShipmentDetailsResp>(
        path,
        requestType: HttpRequestType.get,
        body: {
          'id': shipmentId,
        },
        headers: {
          'Content-Type': 'application/json',
          'Authorization': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return shipmentDetailsResponse;
  }

  Future<InvoiceDetailsResp?> detailsInvoice({
    required token,
    required int invoiceId,
  }) async {
    final String path = 'invoice/details?id=$invoiceId';
    print(path);
    InvoiceDetailsResp? invoiceDetailsResponse;
    try {
      invoiceDetailsResponse = await apiAdmin.invokeApi<InvoiceDetailsResp>(
        path,
        requestType: HttpRequestType.get,
        body: {
          'id': invoiceId,
        },
        headers: {
          'Content-Type': 'application/json',
          'Authorization': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return invoiceDetailsResponse;
  }

  Future<File?> downloadFileLoadingPlan({
    required token,
    required int shipmentId,
    required String fileName,
  }) async {
    final String path = 'shipment/loading-plan?id=$shipmentId';
    print(path);
    File? loadingPlan;
    try {
      dynamic response = await apiAdmin.invokeApi<dynamic>(
        path,
        getFile: true,
        requestType: HttpRequestType.get,
        body: {
          'id': shipmentId,
        },
        headers: {
          'Content-Type': 'application/json',
          'Authorization': token,
        },
      );
      final contentType = response.headers['content-type'];
      if (contentType.toLowerCase().contains('application/pdf')) {
        final directory = await getApplicationDocumentsDirectory();
        final filePath = '${directory.path}/$fileName';
        loadingPlan = File(filePath);
        await loadingPlan.writeAsBytes(response.bodyBytes, flush: true);
      } else
        throw ErrorHandler(exception: "Not Found File").rethrowError();
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return loadingPlan;
  }

  Future<File?> downloadFilebillOfLoading({
    required token,
    required int shipmentId,
    required String fileName,
  }) async {
    final String path = 'shipment/bill-of-lading?id=$shipmentId';
    print(path);
    File? loadingPlan;
    try {
      dynamic response = await apiAdmin.invokeApi<dynamic>(
        path,
        getFile: true,
        requestType: HttpRequestType.get,
        body: {
          'id': shipmentId,
        },
        headers: {
          'Content-Type': 'application/json',
          'Authorization': token,
        },
      );
      final contentType = response.headers['content-type'];
      if (contentType.toLowerCase().contains('application/pdf')) {
        final directory = await getApplicationDocumentsDirectory();
        final filePath = '${directory.path}/$fileName';
        loadingPlan = File(filePath);
        await loadingPlan.writeAsBytes(response.bodyBytes, flush: true);
      } else
        throw ErrorHandler(exception: "Not Found File").rethrowError();
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return loadingPlan;
  }

  Future<List<StatusCount>?> getStatus() async {
    final String path = 'inventory/get-inventory-count';
    List<StatusCount>? status;
    try {
      status = await apiAdmin.invokeApi<List<StatusCount>>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return status;
  }

  Future<CustomerResp?> getCustomers(token) async {
    final String path = 'user/get-all-users';
    CustomerResp? customers;
    try {
      customers = await apiAdmin.invokeApi<CustomerResp>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return customers;
  }

  Future<InwarehouseResp?> getInWareHouses() async {
    final String path = 'setting/get-warehouses';
    InwarehouseResp? inwarehouses;
    try {
      inwarehouses = await apiAdmin.invokeApi<InwarehouseResp>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return inwarehouses;
  }

  Future<ColorResp?> getColors() async {
    final String path = 'lists/colors';
    ColorResp? colors;
    try {
      colors = await apiAdmin.invokeApi<ColorResp>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/json',
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return colors;
  }

  Future<VinDataResp?> getVinData(String vin) async {
    final String path = 'inventory/get-vin-details?vin=$vin';
    VinDataResp? vinData;
    try {
      vinData = await apiAdmin.invokeApi<VinDataResp>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return vinData;
  }

  Future<Map<dynamic, dynamic>?> getYesNoChoise() async {
    final String path = 'setting/yes-no';
    Map<dynamic, dynamic>? choises;
    try {
      choises = await apiAdmin.invokeApi<Map<dynamic, dynamic>>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return choises;
  }

  Future<Map<dynamic, dynamic>?> getInventoryTypeChoise() async {
    final String path = 'setting/inventory-type';
    Map<dynamic, dynamic>? choises;
    try {
      choises = await apiAdmin.invokeApi<Map<dynamic, dynamic>>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return choises;
  }

  Future<Map<dynamic, dynamic>?> getInventoryStatusChoise() async {
    final String path = 'setting/inventory-status';
    Map<dynamic, dynamic>? choises;
    try {
      choises = await apiAdmin.invokeApi<Map<dynamic, dynamic>>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return choises;
  }

  Future<Map<dynamic, dynamic>?> getEngineTypeChoise() async {
    final String path = 'setting/engine-type';
    Map<dynamic, dynamic>? choises;
    try {
      choises = await apiAdmin.invokeApi<Map<dynamic, dynamic>>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return choises;
  }

  Future<BuyersResp?> getBOSShipperBuyers() async {
    final String path = 'lists/buyers';
    BuyersResp? buyers;
    try {
      buyers = await apiAdmin.invokeApi<BuyersResp>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/json',
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return buyers;
  }

  Future<UsppiResp?> getBOSShipperUsppi() async {
    final String path = 'lists/usppi';
    UsppiResp? usppis;
    try {
      usppis = await apiAdmin.invokeApi<UsppiResp>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/json',
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return usppis;
  }

  Future<ShippersResp?> getTitleShippers() async {
    final String path = '/lists/shippers';
    ShippersResp? shippers;
    try {
      shippers = await apiAdmin.invokeApi<ShippersResp>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/json',
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return shippers;
  }

  Future<TitleStatesResp?> getTitleStates() async {
    final String path = '/lists/title-states';
    TitleStatesResp? titles;
    try {
      titles = await apiAdmin.invokeApi<TitleStatesResp>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/json',
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return titles;
  }

  Future<ConeColorResp?> getConeColors() async {
    final String path = '/lists/cone-color';
    ConeColorResp? coneColors;
    try {
      coneColors = await apiAdmin.invokeApi<ConeColorResp>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/json',
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return coneColors;
  }

  Future<AddImageToInventoryResp?> addImageToInventory({
    required token,
    required int id_inventory,
    required int is_private,
    required String image_file,
  }) async {
    final String path = 'inventory/add-image';
    AddImageToInventoryResp? addImageToInventoryResponse;
    try {
      addImageToInventoryResponse =
          await apiAdmin.invokeApi<AddImageToInventoryResp>(
        path,
        requestType: HttpRequestType.post,
        body: {
          'id': id_inventory,
          //'id':8129,
          'is_private': is_private,
          //'is_private':0,
          'file': "123image_file",
        },
        headers: {
          'Content-Type': 'application/json',
          'bearerAuth': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return addImageToInventoryResponse;
  }

  Future<DeleteImageResp?> deleteImageFromCar({
    required token,
    required int id,
  }) async {
    final String path = '/inventory/delete-image';
    DeleteImageResp? deleteImageResponse;
    try {
      deleteImageResponse = await apiAdmin.invokeApi<DeleteImageResp>(
        path,
        requestType: HttpRequestType.post,
        body: {
          'id': id,
        },
        headers: {
          'Content-Type': 'application/json',
          'bearerAuth': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return deleteImageResponse;
  }
}
