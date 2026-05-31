import 'dart:io';
import 'dart:typed_data';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import '../../controllers/app_controller.dart' as appControlll;
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../api/error_handler.dart';
import '../../background_service.dart';
import '../../data/models/inventory/buyers_resp.dart';
import '../../data/models/inventory/color_resp.dart';
import '../../data/models/inventory/cone_color_resp.dart';
import '../../data/models/inventory/customer_resp.dart';
import '../../data/models/inventory/inventory_create_resp.dart';
import '../../data/models/inventory/inventory_details_resp.dart';
import '../../data/models/inventory/inwarehouse_resp.dart';
import '../../data/models/inventory/vin_data_resp.dart';
import '../../data/repositories/inventory_repository.dart' as repo;
import '../../sercives/notification_service.dart';

class CreateInventoryPageController extends GetxController {
  var currentIndex = 0.obs;
  late PageController pageController;
  late final CameraController? _cameraController;
  final ImagePicker picker = ImagePicker();
  List<XFile?> imageFiles = List.generate(10, (index) => null);
  RxBool showOverlay = true.obs; // للتحكم في عرض الصورة التوجيهية
  RxInt currentPage = 0.obs;

  void onPageChanged(int index) {
    currentPage.value = index;
    update();
  }

  Future<void> pickImage(int index) async {
    final XFile? pickedFile =
        await picker.pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      imageFiles[index] = pickedFile;
      update();
    }
  }

  void toggleOverlay() {
    showOverlay.value = !showOverlay.value;
    update();
  }

  @override
  @override
  void onInit() {
    super.onInit();
    pageController = PageController(viewportFraction: 0.8, initialPage: 0);
    pageController.addListener(() {
      if (pageController.page != null) {
        currentPage.value = pageController.page!.round();
      }
    });
  }

  void changePage(int index) {
    pageController.animateToPage(
      index,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
    currentPage.value = index;
    update();
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    pageController.dispose();
    super.dispose();
  }

  var currentStep = 1.obs;
  final List<Map<String, dynamic>> steps = [
    {'step': 1, 'name': 'Basic Info'},
    {'step': 2, 'name': 'Cond. Report'},
    {'step': 3, 'name': 'Location'},
  ];

  String getStepName(int step) {
    return steps.firstWhere((element) => element['step'] == step,
        orElse: () => {'name': 'Unknown'})['name'];
  }

  RxBool loading = false.obs;
  RxBool loadingDetails = false.obs;
  InventoryCreateResp? inventoryCreateResponse;
  InventoryDetailsResp? inventoryDetailsResp;
  CustomerResp? customerResponse;
  InwarehouseResp? inwarehouseResponse;
  ColorResp? colorResponse;
  VinDataResp? vinDataResponse;
  BuyersResp? buyersResponse;
  ConeColorResp? coneColorResponse;
  var yesNoChoisesResponse = <dynamic, dynamic>{}.obs;
  var titleChoisesResponse = <dynamic, dynamic>{}.obs;
  var typeChoisesResponse = <dynamic, dynamic>{}.obs;
  var engineTypeChoisesResponse = <dynamic, dynamic>{}.obs;
  var statusChoisesResponse = <dynamic, String>{}.obs;
  var selfPropelledChoisesResponse = <dynamic, dynamic>{}.obs;
  var optionsCustomer = <dynamic, String>{}.obs;
  var optionsInWareHouse = <dynamic, String>{}.obs;
  var optionsInWareHouseRadioButton = <dynamic, String>{}.obs;

  //var defaultRadioButton = Rxn<int>();
  var optionsColor = <dynamic, String>{}.obs;
  var optionsConeColor = <dynamic, String>{}.obs;
  var optionsKey = {0: "No", 1: "Yes"}.obs;
  var optionsTitle = {0: "No", 1: "Yes"}.obs;
  var optionsBOS = {0: "NA", 1: "Yes", 2: "No"}.obs;
  var optionsBOSType = {1: "domestic", 2: "international"}.obs;
  var optionsBOSShipper = <dynamic, String>{}.obs;
  var optionsSdcard = {0: "No", 1: "Yes"}.obs;
  var optionsCharger = {0: "No", 1: "Yes"}.obs;
  var optionsTitleShipper = <dynamic, String>{}.obs;
  var optionsTitleState = <dynamic, String>{}.obs;

  // Tab Control
  var selectedTabIndex = 0.obs;

  // Fields for Create Tab
  var customer = Rxn<int>();
  var inWarehouse = Rxn<int>();
  var vin = ''.obs;
  var year = ''.obs;
  var make = ''.obs;
  var model = ''.obs;
  var color = ''.obs;
  var weight = ''.obs;
  var value = ''.obs;
  var gasoline = ''.obs;
  var coneNumber = ''.obs;
  var cone_color = Rxn<int>();
  var notes = ''.obs;
  // Fields for Details Tab
  var key = Rxn<int>(0);
  var keyNumber = Rxn<String>('0');
  var title = Rxn<int>(0);
  var type = Rxn<int>();
  var engineType = Rxn<int>();
  var status = Rxn<int>();
  var selfPropelled = Rxn<int>(0);
  var titleShipper = Rxn<int>();
  var titleNumber = ''.obs;
  var titleState = Rxn<int>();
  var titleReceiveTrackingNumber = ''.obs;
  var titleReceiveDate = ''.obs;

  var enableKeyFields = false.obs;
  var showTitleFields = false.obs;

  // Fields for BOS Tab
  var bos = Rxn<int>();
  var showBOSFields = false.obs;
  var bosType = Rxn<int>();
  var bosShipper = Rxn<int>();

  var selectedFileTitleName = ''.obs;
  var selectedFileTitlePath = ''.obs;

  var selectedFileBosName = ''.obs;
  var selectedFileBosPath = ''.obs;

  ///textController
  var vintextController = TextEditingController().obs;
  var yeartextController = TextEditingController().obs;
  var maketextController = TextEditingController().obs;
  var modeltextController = TextEditingController().obs;
  var colortextController = TextEditingController().obs;
  var weighttextController = TextEditingController().obs;
  var valuetextController = TextEditingController().obs;
  var gasolinetextController = TextEditingController().obs;
  var coneNumbertextController = TextEditingController().obs;
  var keyNumbertextController = TextEditingController().obs;
  var titleNumbertextController = TextEditingController().obs;
  var titleReceiveTrackingNumbertextController = TextEditingController().obs;
  var titleReceiveDatetextController = TextEditingController().obs;
  var notestextController = TextEditingController().obs;

  // Add error messages for required fields
  var customerError = Rx<String?>(null);
  var inWarehouseError = Rx<String?>(null);
  var vinError = Rx<String?>(null);
  var imageError = Rx<String?>(null);
  var yearError = Rx<String?>(null);
  var makeError = Rx<String?>(null);
  var modelError = Rx<String?>(null);
  var valueError = Rx<String?>(null);
  var weightError = Rx<String?>(null);
  var colorError = Rx<String?>(null);
  var coneNumberError = Rx<String?>(null);
  var coneColorError = Rx<String?>(null);

  final lastScanned = ''.obs; // Keeps track of the last scanned value
  final debounceDuration =
      Duration(seconds: 2); // Time before a duplicate is allowed
  DateTime? lastScanTime; // Tracks the last scan time
  // Function to handle scanned barcode
  void handleScannedBarcode(String barcode) {
    final currentTime = DateTime.now();
    if (barcode != lastScanned.value ||
        lastScanTime == null ||
        currentTime.difference(lastScanTime!) > debounceDuration) {
      lastScanned.value = barcode;
      lastScanTime = currentTime;
      //vin.value = barcode;
      vintextController.value.text = barcode;
      Get.back();
    }
  }

  @override
  void onClose() {
    //scannerController.dispose();
    super.onClose();
  }

  void changeLoading() {
    loading.value = !loading.value;
  }

  void changeLoadingDetails() {
    loadingDetails.value = !loadingDetails.value;
  }

  // Method to validate the form
  bool validateFormCreate() {
    bool isValid = true;

    if (customer.value == null) {
      customerError.value = "Customer is required";
      isValid = false;
    } else {
      customerError.value = null;
    }

    if (inWarehouse.value == null) {
      inWarehouseError.value = "In Warehouse is required";
      isValid = false;
    } else {
      inWarehouseError.value = null;
    }

    return isValid;
  }

  // Method to validate the form
  void validateFormImages() {
    if (imageFiles.any((element) => element == null) == false) {
      imageError.value = null;
    }
  }

  // Method to validate the form
  bool validateFormDetails() {
    bool isValid = true;

    if (vin.value.isEmpty) {
      vinError.value = "VIN is required";
      isValid = false;
    } else {
      vinError.value = null;
    }
    /*
    if (imageFiles.any((element) => element == null)) {
      imageError.value = "Please upload all images";
      isValid = false;
    } else {
      imageError.value = null;
    }
*/
    return isValid;
  }

  // Method to validate the form
  bool validateForm() {
    bool isValid = true;
    isValid = validateFormCreate();
    if (isValid == false) {
      currentStep.value = 1;
      validateFormDetails();
    } else {
      isValid = validateFormDetails();
      if (isValid == false) currentStep.value = 2;
    }
    return isValid;
  }

  // Update Key Number based on Key field value
  void updateKeyFields() {
    if (key.value == 1) {
      keyNumber.value = '1';
      enableKeyFields.value = true;
    } else {
      keyNumber.value = '0';
      enableKeyFields.value = false;
    }
  }

  // Show/Hide Title Fields based on Title dropdown
  void updateTitleFields() {
    showTitleFields.value = (title.value == 1);
    if (showTitleFields.value == false) {
      titleShipper.value = null;
      titleNumber.value = '';
      titleState.value = null;
      titleReceiveDate.value = '';
      selectedTime.value = '';
      selectedDate.value = '';
      titleReceiveTrackingNumber.value = '';
      selectedFileTitleName.value = '';
    }
  }

  // Show/Hide BOS Fields based on BOS dropdown
  void updateBOSFields() {
    showBOSFields.value = (bos.value == 1);
    bosType.value = null;
    bosShipper.value = null;
    selectedFileBosName.value = '';
  }

  // Method to read the file as binary
  Future<Uint8List> readFileAsBinary(String filePath) async {
    File file = File(filePath);
    return await file.readAsBytes(); // Read file in binary format
  }

  var selectedTime = (DateTime.now().hour.toString().padLeft(2, '0') +
          ":" +
          DateTime.now().minute.toString().padLeft(2, '0') +
          ":" +
          DateTime.now().second.toString().padLeft(2, '0'))
      .obs; // Observable variable for the selected date
  void updateTime(String newDateTime) {
    selectedTime.value = newDateTime; // Update the selected date
  }

  var selectedDate = (DateTime.now().year.toString() +
          "-" +
          DateTime.now().month.toString().padLeft(2, '0') +
          "-" +
          DateTime.now().day.toString().padLeft(2, '0'))
      .obs; // Observable variable for the selected date
  void updateDate(String newDateTime) {
    selectedDate.value = newDateTime; // Update the selected date
  }

  void concatenateDateTime() {
    titleReceiveDate.value =
        '${selectedDate.value} ${selectedTime.value}'; // Concatenate with a space
  }

  Future<void> createInventory() async {
    try {
      changeLoading();
      inventoryCreateResponse = await repo.inventoryRepository.createInventory(
        token: appControlll.appController.userManager.token.toString(),
        warehouse_id: inWarehouse?.value,
        vin: vin?.value,
        year: year?.value,
        make: make?.value,
        model: model?.value,
        color: color?.value,
        keys_included: key?.value ?? null,
        user_id: customer?.value ?? null,
        title: title?.value ?? null,
        type: type.value,
        engine_type: engineType.value,
        notes: notes.value,
        status: status.value,
        self_propelled: selfPropelled.value,
      );
      if (inventoryCreateResponse?.error != null) {
        throw Exception(inventoryCreateResponse?.error!);
      }
    } catch (e) {
      print(e.toString());
      ErrorHandler(exception: e).handlelError();
    } finally {
      changeLoading();
    }
  }

  Future<void> createInventory1() async {
    try {
      await initializeService();

      // Invoke the compression and upload task
      List<String?> imagePaths = imageFiles.map((file) => file?.path).toList();
      FlutterBackgroundService().invoke('add_inventory_with_images', {
        "imagePaths": imagePaths,
        "token": appControlll.appController.userManager.token.toString(),
        "warehouse_id": inWarehouse?.value,
        "vin": vin?.value,
        "year": year?.value,
        "make": make?.value,
        "model": model?.value,
        "color": color?.value,
        "keys_included": key?.value ?? null,
        'user_id': customer?.value ?? null,
        "title": title?.value ?? null,
        "type": type.value,
        "engine_type": engineType.value,
        "notes": notes.value,
        "status": status.value,
        "self_propelled": selfPropelled.value,
        //"id_car": image.path,
      });
      print("Background service invoked for compression and upload.");
    } catch (e) {}
  }

  Future<void> getCustomers() async {
    try {
      //changeLoading();
      customerResponse = await repo.inventoryRepository
          .getCustomers(appController.userManager.token);
      var customers = customerResponse!.result;

      for (int i = 0; i < customers.length; i++) {
        int customerId = customers[i].id!;
        String customerName = customers[i].text!;
        optionsCustomer[customerId] = customerName;
      }
    } catch (e) {
      print(e.toString());
      ErrorHandler(exception: e).handlelError();
    } finally {
      //changeLoading();// Hide loading spinner
    }
  }

  Future<void> getInWareHouses() async {
    try {
      //changeLoading();
      inwarehouseResponse = await repo.inventoryRepository.getInWareHouses();
      var inWareHouses = inwarehouseResponse!.result;
      for (int i = 0; i < inWareHouses.length; i++) {
        int inwarehouseId = inWareHouses[i].id!;
        String inwarehouseValue = inWareHouses[i].companyName == null
            ? ""
            : inWareHouses[i].companyName!;
        String inwarehouseTerminal =
            inWareHouses[i].terminal == null ? "" : inWareHouses[i].terminal!;
        optionsInWareHouse[inwarehouseId] =
            inwarehouseTerminal + ", " + inwarehouseValue;
      }
    } catch (e) {
      print(e.toString());
      ErrorHandler(exception: e).handlelError();
    } finally {
      //changeLoading();// Hide loading spinner
    }
  }

  Future<void> getVinData(String vin) async {
    try {
      //changeLoading();
      vinDataResponse = await repo.inventoryRepository.getVinData(vin);
      year.value = vinDataResponse!.inventoryData!.year!;
      make.value = vinDataResponse!.inventoryData!.make!;
      model.value = vinDataResponse!.inventoryData!.model!;
      color.value = vinDataResponse!.inventoryData!.color!;
    } catch (e) {
      print(e.toString());
      ErrorHandler(exception: e).handlelError();
    } finally {
      //changeLoading();// Hide loading spinner
    }
  }

  Future<void> getDetails() async {
    changeLoadingDetails();
    try {
      await Future.wait([
        getYesNoChoise(),
        getInventoryTypeChoise(),
        getInventoryStatusChoise(),
        getEngineTypeChoise(),
      ]);
    } catch (e) {
      print(e.toString());
      ErrorHandler(exception: e).handlelError();
    } finally {
      changeLoadingDetails();
    }
  }

  Future<void> getYesNoChoise() async {
    try {
      yesNoChoisesResponse.value =
          (await repo.inventoryRepository.getYesNoChoise())!;
    } catch (e) {
      print(e.toString());
      ErrorHandler(exception: e).handlelError();
    } finally {
      //changeLoading();// Hide loading spinner
    }
  }

  Future<void> getInventoryTypeChoise() async {
    try {
      //changeLoading();
      typeChoisesResponse.value =
          (await repo.inventoryRepository.getInventoryTypeChoise())!;
    } catch (e) {
      print(e.toString());
      ErrorHandler(exception: e).handlelError();
    } finally {
      //changeLoading();// Hide loading spinner
    }
  }

  Future<void> getInventoryStatusChoise() async {
    try {
      //changeLoading();
      Map<dynamic, dynamic> response =
          (await repo.inventoryRepository.getInventoryStatusChoise())!;
      statusChoisesResponse.value = response.map(
          (key, value) => MapEntry(int.parse(key), value["name"].toString()));
    } catch (e) {
      print(e.toString());
      ErrorHandler(exception: e).handlelError();
    } finally {
      //changeLoading();// Hide loading spinner
    }
  }

  Future<void> getEngineTypeChoise() async {
    try {
      //changeLoading();
      engineTypeChoisesResponse.value =
          (await repo.inventoryRepository.getEngineTypeChoise())!;
    } catch (e) {
      print(e.toString());
      ErrorHandler(exception: e).handlelError();
    } finally {
      //changeLoading();// Hide loading spinner
    }
  }
}
