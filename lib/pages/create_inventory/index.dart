import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';
import '../../api/error_handler.dart';
import '../../controllers/app_controller.dart';
import '../../data/repositories/inventory_repository.dart';
import '../../res/app_colors.dart';
import '../../routes.dart';
import '../../widgets/CupertinoDropdownField.dart';
import '../../widgets/CupertinoDropdownFieldWithSearch.dart';
import '../../widgets/appbar/simple_appbar.dart';
import '../../widgets/appbar/simple_appbar1.dart';
import '../../widgets/button/app_button.dart';
import '../add_car/vin_popup.dart';
import 'BarcodeScannerPage.dart';
import 'camera_screen.dart';
import 'controller.dart';

class CreateInventoryPage extends StatelessWidget {
  final CreateInventoryPageController createInventoryPageController =
      Get.put(CreateInventoryPageController());
  final InventoryRepository inventoryRepository =
      Get.put(InventoryRepository());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (createInventoryPageController.loading.value) {
        return CupertinoPageScaffold(
          child: Container(
            color: CupertinoColors
                .systemGrey6, // Set the desired background color here
            child: Center(
              child: CupertinoActivityIndicator(
                color: AppColors.primaryColor,
                radius: 15.0.r, // Size of the spinner
              ),
            ),
          ),
        );
      } else {
        return CupertinoPageScaffold(
          backgroundColor: AppColors.backgroundGreyColor,
          navigationBar: null,
          child: Column(
            children: [
              SimpleAppBar1(
                title: 'Create Inventory'.obs,
                leading: true,
              ),
              // العناصر العلوية (مثل الأزرار أو المؤشرات)
              Obx(() => _buildCircularStepIndicator(context)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Obx(() => Text(
                      '${createInventoryPageController.year.value} ${createInventoryPageController.make.value} ${createInventoryPageController.model.value} ${createInventoryPageController.color.value}',
                      style: TextStyle(
                          fontSize: 16.sp, fontWeight: FontWeight.bold),
                    )),
              ),

              // المحتوى الديناميكي (التابات) يأخذ المساحة المتاحة
              Expanded(
                child: Obx(() {
                  switch (createInventoryPageController.currentStep.value) {
                    case 1:
                      return _buildCreateTab(context);
                    case 2:
                      return _buildDetailsTab(context);
                    case 3:
                      return _buildConditionReportContent(context);
                    case 4:
                      return _buildBOSTab(context);
                    default:
                      return _buildBOSTab(context);
                  }
                }),
              ),

              // الزر في الأسفل بنفس التنسيق العلوي
              Container(
                padding: const EdgeInsets.only(
                    bottom: 26.0,
                    top: 8.0), // نفس الهامش الأفقي مثل العناصر العلوية
                margin: EdgeInsets.only(bottom: 80),
                child: CupertinoButton.filled(
                  child: const Text('Save and Continue'),
                  onPressed: () async {
                    if (createInventoryPageController.currentStep.value ==
                        1) {
                      if (createInventoryPageController
                          .validateFormCreate()) {
                        createInventoryPageController.currentStep.value++;
                      } else {
                        appController.showMessage(
                            'Please fill all fields in Create tab.');
                      }
                    } else if (createInventoryPageController
                            .currentStep.value ==
                        2) {
                      if (createInventoryPageController
                          .validateFormDetails()) {
                        createInventoryPageController.currentStep.value++;
                        if (createInventoryPageController.currentStep.value ==
                            3) createInventoryPageController.getDetails();
                      } else {
                        appController.showMessage(
                            'Please fill all fields in Details tab.');
                      }
                    } else {
                      if (createInventoryPageController.validateForm()) {
                        await createInventoryPageController
                            .createInventory1();
                        //Get.deleteAll();
                        Get.offAllNamed(Pages.Home.value);
                        appController
                            .showMessage('Background service started.');
                      } else {
                        appController.showMessage(
                            'Please fill all fields in Create tab.');
                      }
                    }
                  },
                ),
              ),
            ],
          ),
        );
      }
    });
  }

  Widget _buildCircularStepIndicator(BuildContext context) {
    return Center(
      child: Container(
        color: AppColors.backgroundGreyColor,
        padding:
            const EdgeInsets.symmetric(vertical: 20.0), // إضافة مسافة عمودية
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // تمركز العناصر عموديًا
          children: [
            // الدوائر والخطوط الأفقية
            Center(
              // إضافة Center هنا لتمركز الدوائر أفقيًا
              child: Row(
                mainAxisSize:
                    MainAxisSize.min, // لضمان أن الـ Row يأخذ الحجم الأدنى
                mainAxisAlignment:
                    MainAxisAlignment.center, // تمركز العناصر أفقيًا
                children: List.generate(3, (index) {
                  final step = index + 1;
                  final isActive =
                      createInventoryPageController.currentStep.value == step;
                  final isCompleted =
                      createInventoryPageController.currentStep.value > step;

                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Center(
                        child: GestureDetector(
                          onTap: () {
                            createInventoryPageController.currentStep.value =
                                step;
                            if (step == 3)
                              createInventoryPageController.getDetails();
                          },
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: isActive || isCompleted
                                        ? CupertinoColors.activeBlue
                                        : CupertinoColors.systemGrey,
                                    width: 3,
                                  ),
                                ),
                              ),
                              Container(
                                width: 25,
                                height: 25,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: isCompleted
                                      ? CupertinoColors.activeBlue
                                      : AppColors.whiteColor,
                                ),
                                child: Center(
                                  child: Text(
                                    step.toString(),
                                    style: TextStyle(
                                      color: isActive
                                          ? CupertinoColors.activeBlue
                                          : isCompleted
                                              ? CupertinoColors.white
                                              : CupertinoColors.systemGrey,
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (step < 3)
                        Container(
                          width: 80, // عرض الخط الواصل يمكن تعديله
                          height: 3,
                          color: isCompleted
                              ? CupertinoColors.activeBlue
                              : CupertinoColors.systemGrey,
                        ),
                    ],
                  );
                }),
              ),
            ),
            const SizedBox(height: 16), // مسافة بين الدوائر والأسماء
            // الأسماء تحت الدوائر
            Center(
              // تمركز الأسماء أفقيًا
              child: Row(
                mainAxisSize:
                    MainAxisSize.min, // لضمان أن الـ Row يأخذ الحجم الأدنى
                mainAxisAlignment:
                    MainAxisAlignment.center, // تمركز الأسماء أفقيًا
                children: List.generate(3, (index) {
                  final step = index + 1;
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20.0), // مسافة بين الأسماء
                    child: Text(
                      createInventoryPageController.getStepName(step),
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16.sp),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCreateTab(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        margin: EdgeInsets.all(8),
        child: CupertinoFormSection(
          backgroundColor: AppColors.backgroundGreyColor,
          children: [
            Container(
              color: AppColors.whiteColor,
              child: CupertinoDropdownFieldWithSearch(
                label: "Customer",
                value: createInventoryPageController.customer.value,
                options: createInventoryPageController.optionsCustomer,
                onPressed: () async {
                  await createInventoryPageController.getCustomers();
                },
                errorField: createInventoryPageController.customerError,
                onChanged: (newValue) {
                  createInventoryPageController.customer.value = newValue;
                  // Clear the error message if customer is selected
                  if (newValue != null) {
                    createInventoryPageController.customerError.value = null;
                  }
                },
              ),
            ),
            Container(
              color: AppColors.whiteColor,
              child: CupertinoDropdownFieldWithSearch(
                label: "In Warehouse",
                value: createInventoryPageController.inWarehouse.value,
                errorField: createInventoryPageController.inWarehouseError,
                options: createInventoryPageController.optionsInWareHouse,
                onPressed: () async {
                  await createInventoryPageController.getInWareHouses();
                },
                onChanged: (newValue) {
                  createInventoryPageController.inWarehouse.value = newValue;
                  // Clear the error message if customer is selected
                  if (newValue != null) {
                    createInventoryPageController.inWarehouseError.value = null;
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Details Tab UI
  Widget _buildDetailsTab(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        margin: EdgeInsets.all(8),
        child: Column(
          children: [
            SizedBox(height: 16),
            // VIN Field
            Container(
              decoration: BoxDecoration(
                color: AppColors.whiteColor,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                      color: AppColors.whiteColor,
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: Obx(() => Column(
                                  children: [
                                    // Show error message if it exists
                                    if (createInventoryPageController
                                                .vinError !=
                                            null &&
                                        createInventoryPageController
                                                .vinError.value !=
                                            null &&
                                        createInventoryPageController
                                                .vin.value ==
                                            '')
                                      SizedBox(
                                        height: 15.h,
                                        child: Text(
                                          createInventoryPageController
                                              .vinError.value!,
                                          style: TextStyle(
                                              color: Colors.red,
                                              fontSize: 10.sp),
                                        ),
                                      ),
                                    CupertinoTextField(
                                      onChanged: (value) {
                                        createInventoryPageController
                                            .vin.value = value;
                                        if (createInventoryPageController
                                                    .vinError !=
                                                null &&
                                            value.isNotEmpty) {
                                          createInventoryPageController
                                              .vinError.value = null;
                                        }
                                      },
                                      onTap: () {
                                        _showVinPopup(
                                            context); // فتح Pop-up عند النقر
                                      },
                                      placeholderStyle: TextStyle(
                                          fontSize: 14.sp,
                                          color:
                                              CupertinoColors.placeholderText),
                                      placeholder: 'VIN*',
                                      controller: TextEditingController(
                                          text: createInventoryPageController
                                              .vin.value),
                                      readOnly: true, // لمنع الكتابة مباشرة
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                            color: CupertinoColors.systemGrey),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                  ],
                                )),
                          ),
                          Container(
                              width: 50.w,
                              child: CupertinoButton(
                                  onPressed: () {
                                    _showVinPopup(
                                        context); // فتح Pop-up عند النقر
                                  },
                                  child: Center(
                                    child: Icon(
                                      CupertinoIcons.qrcode,
                                      color: AppColors.primaryColor,
                                    ),
                                  ))),
                        ],
                      )),
                ],
              ),
            ),
            // Vehicle Information
            Container(
              decoration: BoxDecoration(),
              child: Text(
                "Vehicle Information",
                style: TextStyle(fontSize: 14.sp),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: AppColors.whiteColor,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextField(
                    "Year",
                    createInventoryPageController.year,
                    textInputNumber: true,
                    textController:
                        createInventoryPageController.yeartextController.value,
                    errorField: createInventoryPageController.yearError,
                  ),
                  _buildTextField(
                    "Make",
                    createInventoryPageController.make,
                    textController:
                        createInventoryPageController.maketextController.value,
                    errorField: createInventoryPageController.makeError,
                  ),
                  _buildTextField(
                    "Model",
                    createInventoryPageController.model,
                    textController:
                        createInventoryPageController.modeltextController.value,
                    errorField: createInventoryPageController.modelError,
                  ),
                  _buildTextField(
                    "Color",
                    createInventoryPageController.color,
                    textController:
                        createInventoryPageController.colortextController.value,
                    errorField: createInventoryPageController.colorError,
                  ),
                ],
              ),
            ),
            Container(
              color: Colors.grey[200],
              child: Column(
                children: [
                  SizedBox(height: 16),
                  Container(
                    height: 200,
                    child: GetBuilder<CreateInventoryPageController>(
                      init: CreateInventoryPageController(),
                      builder: (controller) => Obx(() => Column(
                            children: [
                              if (controller.imageError != null &&
                                  controller.imageError!.value != null)
                                SizedBox(
                                  height: 15.h,
                                  child: Text(
                                    controller.imageError!.value!,
                                    style: TextStyle(
                                        color: Colors.red, fontSize: 10.sp),
                                  ),
                                ),
                              Expanded(
                                child: PageView.builder(
                                  controller: controller.pageController,
                                  onPageChanged: controller.onPageChanged,
                                  itemCount: 10,
                                  itemBuilder: (context, index) {
                                    return GestureDetector(
                                      onTap: () async {
                                        await Get.to(() => CameraScreen(
                                            controller: controller,
                                            index: index));
                                        controller.validateFormImages();
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 5.0),
                                        child: Stack(
                                          children: [
                                            if (controller.imageFiles[index] !=
                                                null)
                                              Image.file(
                                                File(controller
                                                    .imageFiles[index]!.path),
                                                fit: BoxFit.cover,
                                                width: double.infinity,
                                                height: double.infinity,
                                              )
                                            else
                                              Image.asset(
                                                'assets/cars/car_${index + 1}.png',
                                                fit: BoxFit.fill,
                                                width: double.infinity,
                                                height: double.infinity,
                                              ),
                                            Positioned(
                                              top: 10,
                                              left: 10,
                                              child: Text(
                                                '${index + 1}',
                                                style: TextStyle(
                                                  fontSize: 22.sp,
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                  pageSnapping: true,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: List.generate(
                                      10,
                                      (index) => buildDot(
                                          index,
                                          Get.find<
                                              CreateInventoryPageController>())),
                                ),
                              ),
                            ],
                          )),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConditionReportContent(BuildContext context) {
    return Obx(() {
      if (createInventoryPageController.loadingDetails.value) {
        return CupertinoPageScaffold(
          child: Container(
            color: CupertinoColors
                .systemGrey6, // Set the desired background color here
            child: Center(
              child: CupertinoActivityIndicator(
                color: AppColors.primaryColor,
                radius: 15.0.r, // Size of the spinner
              ),
            ),
          ),
        );
      } else {
        return SingleChildScrollView(
          child: CupertinoFormSection(
            backgroundColor: AppColors.backgroundGreyColor,
            children: [
              // VIN Field
              Container(
                color: AppColors.backgroundGreyColor,
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildOption(
                        'Key',
                        createInventoryPageController.yesNoChoisesResponse,
                        createInventoryPageController.key),
                    _buildTextField(
                      "Key Number",
                      createInventoryPageController.keyNumber,
                      textInputNumber: true,
                      textController: createInventoryPageController
                          .keyNumbertextController.value,
                      enable:
                          createInventoryPageController.enableKeyFields.value
                              ? true
                              : false,
                    ),
                    _buildOption(
                        'Title',
                        createInventoryPageController.yesNoChoisesResponse,
                        createInventoryPageController.title),
                    _buildOption(
                        'Type',
                        createInventoryPageController.typeChoisesResponse,
                        createInventoryPageController.type),
                    _buildOption(
                        'Engine Type',
                        createInventoryPageController.engineTypeChoisesResponse,
                        createInventoryPageController.engineType),
                    _buildOption(
                        'Self propelled',
                        createInventoryPageController.yesNoChoisesResponse,
                        createInventoryPageController.selfPropelled),
                    CupertinoDropdownField(
                      label: "Status",
                      value: createInventoryPageController.status.value,
                      options:
                          createInventoryPageController.statusChoisesResponse,
                      onChanged: (newValue) {
                        createInventoryPageController.status.value = newValue;
                      },
                    ),
                    SizedBox(height: 20.h),
                    Text(
                      'Add Go App Condition Report Notes',
                      style: TextStyle(fontSize: 14.sp),
                    ),
                    Container(
                      width: double.infinity,
                      height: 100.h,
                      child: CupertinoTextField(
                        onChanged: (value) {
                          createInventoryPageController.notes.value = value;
                        },
                        textAlign: TextAlign.start,
                        placeholderStyle: TextStyle(
                            fontSize: 14.sp,
                            color: CupertinoColors.placeholderText),
                        placeholder: 'Add notes here... Max of 200 characters',
                        controller: createInventoryPageController
                            .notestextController.value,
                        maxLines: 5,
                        padding: EdgeInsets.symmetric(
                            vertical: 15.h, horizontal: 20.w),
                        decoration: BoxDecoration(
                          border: Border.all(color: CupertinoColors.systemGrey),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        );
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                  child: Text('2019 LEXUS RX 450H BA BEIGE',
                      style: CupertinoTheme.of(context)
                          .textTheme
                          .navTitleTextStyle)),
              SizedBox(height: 20.h),
              _buildOption(
                  'KEY',
                  createInventoryPageController.yesNoChoisesResponse,
                  createInventoryPageController.key),
              _buildOption(
                  'TITLE',
                  createInventoryPageController.yesNoChoisesResponse,
                  createInventoryPageController.title),
              _buildOption(
                  'Type',
                  createInventoryPageController.typeChoisesResponse,
                  createInventoryPageController.type),
              _buildOption(
                  'Engine Type',
                  createInventoryPageController.engineTypeChoisesResponse,
                  createInventoryPageController.engineType),
              _buildOption(
                  'Self propelled',
                  createInventoryPageController.yesNoChoisesResponse,
                  createInventoryPageController.selfPropelled),
              CupertinoDropdownField(
                label: "Status",
                value: createInventoryPageController.status.value,
                options: createInventoryPageController.statusChoisesResponse,
                onChanged: (newValue) {
                  createInventoryPageController.status.value = newValue;
                },
              ),
              SizedBox(height: 20),
              Text('Add GoGo Condition Report Notes'),
              CupertinoTextField(
                placeholder: 'Add notes here... Max of 200 characters',
                maxLength: 200,
              ),
              const SizedBox(height: 20),
              CupertinoButton.filled(
                child: const Text('Save and Continue'),
                onPressed: () {
                  createInventoryPageController.currentStep.value =
                      3; // الانتقال إلى المرحلة التالية
                },
              ),
            ],
          ),
        );
      }
    });
    ;
  }

  // BOS Tab UI
  Widget _buildBOSTab(BuildContext context) {
    return SingleChildScrollView(
      child: CupertinoFormSection(
        //header: Text("BOS"),
        children: [
          Obx(
            () => CupertinoDropdownField(
              label: "BOS",
              value: createInventoryPageController.bos.value,
              options: createInventoryPageController.optionsBOS,
              onChanged: (value) {
                createInventoryPageController.bos.value = value;
                createInventoryPageController.updateBOSFields();
              },
            ),
          ),
          Obx(() {
            return createInventoryPageController.showBOSFields.value
                ? Column(
                    children: [
                      CupertinoDropdownField(
                        label: "BOS Type",
                        value: createInventoryPageController.bosType.value,
                        options: createInventoryPageController.optionsBOSType,
                        onChanged: (value) {
                          createInventoryPageController.bosType.value = value;
                          createInventoryPageController.optionsBOSShipper =
                              <dynamic, String>{}.obs;
                          createInventoryPageController.bosShipper.value = null;
                        },
                      ),
                      CupertinoDropdownField(
                        label: "BOS Shipper",
                        value: createInventoryPageController.bosShipper.value,
                        options:
                            createInventoryPageController.optionsBOSShipper,
                        onPressed: () async {},
                        onChanged: (newValue) {
                          createInventoryPageController.bosShipper.value =
                              newValue;
                        },
                      ),
                      _buildFileUploadField("BOS File", "BOS"),
                    ],
                  )
                : Container();
          }),
        ],
      ),
    );
  }

  void _showVinPopup(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Scan or Enter VIN'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // رسم توضيحي (Placeholder)
            Icon(CupertinoIcons.barcode_viewfinder,
                size: 100, color: CupertinoColors.systemGrey),
            SizedBox(height: 16),
            // زر Turn On Scanner
            CupertinoButton.filled(
              child: Center(
                  child: Text(
                'TURN ON SCANNER',
                style: TextStyle(fontSize: 12.sp),
                textAlign: TextAlign.start,
              )),
              onPressed: () async {
                var status = await Permission.camera.request();
                if (status.isGranted) {
                  String? scannedVin = await Get.to(() => BarcodeScannerPage());
                  if (scannedVin != null) {
                    createInventoryPageController.vin.value = scannedVin;
                  }
                } else {
                  ErrorHandler(exception: 'Camera permission denied')
                      .handlelError();
                }
              },
            ),
            SizedBox(height: 16),
            Text('OR', style: TextStyle(color: CupertinoColors.systemGrey)),
            SizedBox(height: 16),
            // اختيار نوع المركبة
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Select Vehicle Type *'),
                Row(
                  children: [
                    Text('AUTOMOBILE',
                        style: TextStyle(color: CupertinoColors.systemGrey)),
                    Icon(CupertinoIcons.chevron_down, size: 16),
                  ],
                ),
              ],
            ),
            SizedBox(height: 16),
            // حقل إدخال VIN يدوياً
            CupertinoTextField(
              controller: createInventoryPageController.vintextController.value,
              placeholder: 'Enter VIN',
              decoration: BoxDecoration(
                border: Border.all(color: CupertinoColors.systemGrey),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            SizedBox(height: 16),
            // أزرار Close و Decode
          ],
        ),
        actions: [
          Container(
            margin: EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.circular(8.0.r),
            ),
            child: CupertinoDialogAction(
              textStyle: TextStyle(color: AppColors.whiteColor),
              child: Text('Close'),
              onPressed: () {
                Get.back();
              },
            ),
          ),
          Container(
            margin: EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.circular(8.0.r),
            ),
            child: CupertinoDialogAction(
              textStyle: TextStyle(color: AppColors.whiteColor),
              child: Text('Decode'),
              onPressed: () {
                if (createInventoryPageController
                    .vintextController.value.text.isNotEmpty) {
                  createInventoryPageController.vin.value =
                      createInventoryPageController
                          .vintextController.value.text;
                  Get.back();
                  createInventoryPageController
                      .getVinData(createInventoryPageController.vin.value);
                } else {
                  Get.snackbar('Error', 'Please enter a VIN');
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  // Bottom Buttons
  Widget _buildBottomButtons() {
    return Container(
      decoration: BoxDecoration(
        color: CupertinoColors.systemGrey5,
        borderRadius: BorderRadius.circular(8.0.r),
      ),
      margin: EdgeInsets.all(5.0.r),
      child: Padding(
        padding: EdgeInsets.all(16.0.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AppElevatedButton(
              text: "Save and Create New",
              onPressed: () async {
                if (createInventoryPageController.validateForm()) {
                } else {
                  appController
                      .showMessage('Please fill all fields in Create tab.');
                }
              },
            ),
            SizedBox(height: 10.h),
            AppElevatedButton(
              text: "Save and Add Images",
              onPressed: () {},
            ),
            SizedBox(height: 10.h),
            AppElevatedButton(
              text: "Save and Continue",
              onPressed: () async {
                if (createInventoryPageController.validateForm()) {
                  if (createInventoryPageController.inventoryCreateResponse !=
                          null &&
                      createInventoryPageController
                              .inventoryCreateResponse?.error ==
                          null) {
                    //Get.offAndToNamed(Pages.InWareHouse.value);
                    appController
                        .showMessage('Inventory created successfully.');
                  }
                } else {
                  appController
                      .showMessage('Please fill all fields in Create tab');
                }
              },
            ),
            // Add your recently added items here
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, Rx controllerField,
      {bool enable = true,
      bool readOnly = false,
      bool isTextDate = false,
      bool iconButton = false,
      bool textInputNumber = false,
      TextEditingController? textController,
      BuildContext? context,
      Rx<String?>? errorField,
      void Function()? onSubmitted}) {
    if (textController != null) {
      textController.text = controllerField.value.toString();
    }
    return Padding(
      padding: EdgeInsets.all(16.0.r),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Show error message if it exists
          if (errorField != null &&
              errorField.value != null &&
              controllerField.value == '')
            SizedBox(
              height: 15.h,
              child: Text(
                errorField.value!,
                style: TextStyle(color: Colors.red, fontSize: 10.sp),
              ),
            ),
          CupertinoTextField(
            controller: textController,
            /*controller: (controllerField.value != null)
                ? TextEditingController(text: controllerField.value.toString())
                : null,
            */
            onChanged: (value) {
              controllerField.value = value;
              if (errorField != null && value.isNotEmpty) {
                errorField.value = null;
              }
            },
            suffix: isTextDate
                ? GestureDetector(
                    onTap: () {
                      createInventoryPageController.concatenateDateTime();
                      _selectTime(context!);
                      _selectDate(context!);
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: Icon(
                        CupertinoIcons.calendar,
                        color: CupertinoColors.systemGrey,
                      ),
                    ),
                  )
                : iconButton
                    ? GestureDetector(
                        onTap: () {
                          Get.toNamed(Pages.BarcodeScanner.value,
                              arguments: "create"); // Open the scanner
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(
                              right: 10), // Adjust padding as needed
                          child: Icon(
                            CupertinoIcons.qrcode,
                            color: CupertinoColors.systemGrey,
                          ),
                        ),
                      )
                    : null,
            onSubmitted: (value) => onSubmitted!(),
            placeholder: label,
            placeholderStyle: TextStyle(
                fontSize: 14.sp, color: CupertinoColors.placeholderText),
            enabled: enable,
            readOnly: readOnly,
            textAlign: TextAlign.left,
            // Align text to the left
            keyboardType: textInputNumber ? TextInputType.number : null,
            inputFormatters: textInputNumber
                ? <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly]
                : null,
            padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
            textDirection: TextDirection.rtl,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.buttonColor),
              borderRadius: BorderRadius.circular(8.0.r),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFileUploadField(String label, String file) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 13.sp, color: AppColors.greyColor),
        ),
        SizedBox(height: 10.h),
        // Upload file button with icon
        GestureDetector(
          onTap: () => {},
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              color: CupertinoColors.activeBlue,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(CupertinoIcons.cloud_upload, color: Colors.white),
                SizedBox(width: 8),
                Text(
                  'Upload File',
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ),

        SizedBox(height: 20.h),

        // Display selected file path
        Obx(() {
          if (file == "BOS") {
            return createInventoryPageController
                    .selectedFileBosName.value.isNotEmpty
                ? Text(
                    'Selected File: ${createInventoryPageController.selectedFileBosName.value}',
                    style: TextStyle(fontSize: 14.sp, color: Colors.black),
                  )
                : Text(
                    'No file selected',
                    style: TextStyle(fontSize: 14.sp, color: Colors.black),
                  );
          } else {
            return createInventoryPageController
                    .selectedFileTitleName.value.isNotEmpty
                ? Text(
                    'Selected File: ${createInventoryPageController.selectedFileTitleName.value}',
                    style: TextStyle(fontSize: 14.sp, color: Colors.black),
                  )
                : Text(
                    'No file selected',
                    style: TextStyle(fontSize: 14.sp, color: Colors.black),
                  );
          }
        }),
        SizedBox(height: 20.h),
      ],
    );
  }

  // Function to show the Cupertino Date & Time Picker
  void _selectDate(BuildContext context) {
    showCupertinoModalPopup(
      context: context,
      builder: (context) => Container(
        height: 400.h,
        color: Colors.white,
        child: Column(
          children: [
            Container(
              height: 300.h,
              child: CupertinoDatePicker(
                initialDateTime: DateTime.now(),
                mode: CupertinoDatePickerMode.date,
                minuteInterval: 1, // Interval for minutes
                onDateTimeChanged: (DateTime newDateTime) {
                  createInventoryPageController.updateDate(
                      newDateTime.year.toString() +
                          "-" +
                          newDateTime.month.toString().padLeft(2, '0') +
                          "-" +
                          newDateTime.day.toString().padLeft(2, '0'));
                  createInventoryPageController.concatenateDateTime();
                },
              ),
            ),
            CupertinoButton(
              child: Text('Done',
                  style: TextStyle(
                      fontSize: 23.sp, color: AppColors.primaryColor)),
              onPressed: () {
                Navigator.of(context).pop(); // Close the date picker
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(
      String title, Map<dynamic, dynamic>? choices, Rxn<int> selected) {
    return Obx(() {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                    color: AppColors.primaryColor),
              ),
            ),
            CupertinoSlidingSegmentedControl<int>(
              thumbColor: AppColors.primaryColor,
              padding: EdgeInsets.all(0),
              backgroundColor: AppColors.whiteColor,
              children: choices!.map((key, value) {
                final int choiceKey =
                    int.parse(key); // تحويل المفتاح إلى عدد صحيح
                return MapEntry(choiceKey, Builder(builder: (context) {
                  return Container(
                    padding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 16), // زيادة الحجم بزيادة التباعد
                    child: Text(
                      value.toString(),
                      style: TextStyle(
                        color: selected.value == choiceKey
                            ? Colors.white
                            : Colors.black, // لون النص حسب التحديد
                        fontSize: 14.sp, // زيادة حجم النص
                      ),
                    ),
                  );
                }));
              }),
              onValueChanged: (int? newValue) {
                selected.value = newValue;
                if (title == "Key") {
                  createInventoryPageController.updateKeyFields();
                }
              },
              groupValue: selected.value,
            ),
          ],
        ),
      );
    });
  }

  // Function to show the Cupertino Date & Time Picker
  void _selectTime(BuildContext context) {
    showCupertinoModalPopup(
      context: context,
      builder: (context) => Container(
        height: 400.h,
        color: Colors.white,
        child: Column(
          children: [
            Container(
              height: 300.h,
              child: CupertinoDatePicker(
                initialDateTime: DateTime.now(),
                mode: CupertinoDatePickerMode.time,
                minuteInterval: 1, // Interval for minutes
                onDateTimeChanged: (DateTime newDateTime) {
                  createInventoryPageController.updateTime(newDateTime.hour
                          .toString()
                          .padLeft(2, '0') +
                      ":" +
                      newDateTime.minute.toString().padLeft(2, '0') +
                      ":" +
                      newDateTime.second.toString().padLeft(
                          2, '0')); // Update date and time in the controller
                  createInventoryPageController.concatenateDateTime();
                },
              ),
            ),
            CupertinoButton(
              child: Text('Done',
                  style: TextStyle(
                      fontSize: 23.sp, color: AppColors.primaryColor)),
              onPressed: () {
                Navigator.of(context).pop(); // Close the date picker
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget buildDot(int index, CreateInventoryPageController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: GestureDetector(
        onTap: () => controller.changePage(index),
        child: Obx(() => Container(
              width: 8.0,
              height: 8.0,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: controller.currentPage.value == index
                    ? CupertinoColors.activeBlue
                    : CupertinoColors.systemGrey,
              ),
            )),
      ),
    );
  }

  Widget buildCarImageSlider() {
    final List<String> carImageUrls = [
      'https://ishipuserapp.com/car1.jpg',
      'https://ishipuserapp.com/car2.jpg',
      'https://ishipuserapp.com/car3.jpg',
      // أضف المزيد حسب الحاجة (10 صور)
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16),
      child: SizedBox(
        height: 140,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: carImageUrls.map((url) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 6),
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: CupertinoColors.systemGrey5,
                  image: DecorationImage(
                    image: NetworkImage(url),
                    fit: BoxFit.cover,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildStep(
      BuildContext context, String step, String label, bool active) {
    return Column(
      children: [
        CircleAvatar(
          radius: 15,
          backgroundColor:
              active ? CupertinoColors.activeBlue : CupertinoColors.systemGrey,
          child: Text(step, style: TextStyle(color: CupertinoColors.white)),
        ),
        SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget _buildDropdownField(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Row(
            children: [
              Text(value, style: TextStyle(color: CupertinoColors.systemGrey)),
              Icon(CupertinoIcons.chevron_down, size: 16),
            ],
          ),
        ],
      ),
    );
  }

  // Pop-up لإدخال VIN
}
