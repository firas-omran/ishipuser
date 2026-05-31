import 'dart:io';

import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:marquee/marquee.dart';

import '../../res/app_colors.dart';
import '../../routes.dart';
import '../../widgets/appbar/simple_appbar.dart';
import '../../widgets/appbar/simple_appbar1.dart';
import '../inventory_details/controller.dart';
import '../inventory_details/index.dart';
import '../pdf_viewer/controller.dart';
import '../pdf_viewer/index.dart';
import 'controller.dart';

class DetailsShipmentPage extends StatelessWidget {
  final DetailsShipmentPageController detailsshipmentPageController =
      Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (detailsshipmentPageController.loading.value) {
        return CupertinoPageScaffold(
          child: Container(
            color: CupertinoColors.systemGrey6,
            child: Center(
              child: CupertinoActivityIndicator(
                color: AppColors.primaryColor,
                radius: 15.0.r,
              ),
            ),
          ),
        );
      } else {
        return CupertinoPageScaffold(
          backgroundColor: Colors.white,
          navigationBar: null,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SimpleAppBar1(
                  title:
                  'CONTINER # ${detailsshipmentPageController.carData.idRefNum}'
                      .obs,
                ),
                _buildImageSlider(context),
                _buildShipmentDetails(),
                SizedBox(
                  height: 30.h,
                ),
                _buildShipmentCars(),
                SizedBox(
                  height: 30.h,
                ),
                _buildShipmentInfo(),
                SizedBox(
                  height: 30.h,
                ),
                _buildShipmentLinks(),
                detailsshipmentPageController.carData.googleLink != ""
                    ? SizedBox(
                        height: 30.h,
                      )
                    : Container(),
                _buildShipmentDownload(context),
                SizedBox(
                  height: 30.h,
                ),
                _buildShipmentTimeLine(),
              ],
            ),
          ),
        );
      }
    });
  }

  Widget _buildImageSlider(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
                height: 300.0.h,
                padding: EdgeInsets.symmetric(horizontal: 5.0.w, vertical: 5.h),
                child: ClipRRect(
                    borderRadius: BorderRadius.circular(10.0.r),
                    child: Image.asset(
                      'assets/images/default_image_container.jpg',
                      width: 400.w,
                      height: 300.h,
                      fit: BoxFit.cover,
                    )))
          ],
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.0.w, vertical: 5.0.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Row(
                children: [
                  Container(
                    width: 200.w,
                    padding:
                        EdgeInsets.symmetric(vertical: 8.h, horizontal: 10.w),
                    decoration: BoxDecoration(
                      color: detailsshipmentPageController.getStatusColor(
                        detailsshipmentPageController.carData.status!.value!
                            .toLowerCase(),
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                            '${detailsshipmentPageController.carData.status!.value}',
                            style: TextStyle(
                                fontSize: 15.sp, color: Colors.black)),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildShipmentDetails() {
    return Padding(
      padding: EdgeInsets.only(right: 16.w, left: 16.w, top: 5.0.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInfo('SHIPMENT NUMBER',
              detailsshipmentPageController.carData.idRefNum),
          SizedBox(
            height: 10.h,
          ),
          _buildInfo(
              'CONSIGNEE',
              detailsshipmentPageController.carData.consignee!.firstName +
                  " " +
                  detailsshipmentPageController.carData.consignee!.lastName),
          SizedBox(
            height: 10.h,
          ),
          _buildInfo(
              'ADDRESS',
              detailsshipmentPageController.carData.consignee!.address +
                  "\n" +
                  detailsshipmentPageController.carData.consignee!.city +
                  "\n" +
                  detailsshipmentPageController.carData.consignee!.country),
          SizedBox(
            height: 10.h,
          ),
        ],
      ),
    );
  }

  Widget _buildShipmentCars() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(right: 16.w, left: 16.w),
          child: Text(
            'CARGO',
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
        Container(
          height: 200.h,
          padding: EdgeInsets.only(right: 16.w, left: 16.w, top: 5.0.h),
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  itemCount:
                      detailsshipmentPageController.carData.cargo!.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        Get.put(DetailsInventoryPageController(
                            carId: detailsshipmentPageController
                                .carData.cargo[index].id
                                .toString()));
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => DetailsInventoryPage(),
                          ),
                        );
                      },
                      child: Padding(
                        padding: EdgeInsets.all(8.0.w),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                    flex: 1,
                                    child: Text(
                                      detailsshipmentPageController
                                          .carData.cargo[index].code,
                                      style: TextStyle(fontSize: 14.sp),
                                    )),
                                Expanded(
                                    flex: 2,
                                    child: Text(
                                        [
                                          detailsshipmentPageController
                                              .carData.cargo[index].year,
                                          detailsshipmentPageController
                                              .carData.cargo[index].make,
                                          detailsshipmentPageController
                                              .carData.cargo[index].model
                                        ]
                                            .where((e) =>
                                                e != null &&
                                                e.trim().isNotEmpty)
                                            .join(' , '),
                                        style: TextStyle(fontSize: 14.sp))),
                                Expanded(
                                    flex: 1,
                                    child: Text(
                                        detailsshipmentPageController
                                            .carData.cargo[index].vin,
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          color: CupertinoColors.activeBlue,
                                          decoration: TextDecoration.underline,
                                          decorationColor:
                                              CupertinoColors.activeBlue,
                                        ))),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildShipmentInfo() {
    return Padding(
      padding: EdgeInsets.only(right: 16.w, left: 16.w, top: 5.0.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInfo(
              'BOOKING NUMBER', detailsshipmentPageController.carData.booking),
          SizedBox(
            height: 10.h,
          ),
          _buildInfo(
              'CONTAINER#', detailsshipmentPageController.carData.number),
          SizedBox(
            height: 10.h,
          ),
          _buildInfo(
              'SHIPPING LINE ', detailsshipmentPageController.carData.carrier),
          SizedBox(
            height: 10.h,
          ),
          _buildInfo(
              'VESSEL/VOYAGE ', detailsshipmentPageController.carData.vessel),
          SizedBox(
            height: 10.h,
          ),
          _buildInfo('SEAL # ', detailsshipmentPageController.carData.sealNum),
          SizedBox(
            height: 10.h,
          ),
          _buildInfo('PORT OF LOADING ',
              detailsshipmentPageController.carData.portOfOrigin),
          SizedBox(
            height: 10.h,
          ),
          _buildInfo('PORT OF DISCHARGE ',
              detailsshipmentPageController.carData.portOfDestination),
          SizedBox(
            height: 10.h,
          ),
        ],
      ),
    );
  }

  Widget _buildShipmentLinks() {
    return Padding(
      padding: EdgeInsets.only(right: 16.w, left: 16.w, top: 5.0.h),
      child: detailsshipmentPageController.carData.googleLink != ""
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                    width: 125.w,
                    child: Text(
                      "Google meet: ",
                      style: TextStyle(fontSize: 18.sp),
                    )),
                SizedBox(
                  width: 10.w,
                ),
                GestureDetector(
                  onTap: () {
                    detailsshipmentPageController.launchURL(
                        detailsshipmentPageController.carData.googleLink);
                  },
                  child: Container(
                    width: 215.w,
                    child: Text(
                      detailsshipmentPageController.carData.googleLink,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: CupertinoColors.activeBlue,
                        decoration: TextDecoration.underline,
                        decorationColor: CupertinoColors.activeBlue,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                )
              ],
            )
          : Container(),
    );
  }

  Widget _buildShipmentDownload(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 16.w, left: 16.w, top: 5.0.h),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () async {
            File? downloadedFile =
                await detailsshipmentPageController.downloadFilebillOfLoading(
              'bill-of-loading_${detailsshipmentPageController.carId}.pdf',
            );
            if (downloadedFile != null) {
              if (downloadedFile.path.endsWith('.pdf')) {
                Get.put(FileViewerPageController(file: downloadedFile));
                Navigator.push(
                  context,
                  CupertinoPageRoute(
                    builder: (context) => FileViewerPage(),
                  ),
                );
              }
            }
          },
          color: AppColors.secondaryColor,
          child: Padding(
            padding: EdgeInsets.all(16.0.w),
            child: Text(
              'Bill Of Loading',
            ),
          ),
        ),
        CupertinoButton(
          padding: EdgeInsets.zero,
          color: Colors.green,
          onPressed: () async {
            File? downloadedFile =
                await detailsshipmentPageController.downloadFileLoadingPlan(
              'loading-plan_${detailsshipmentPageController.carId}.pdf',
            );
            if (downloadedFile != null) {
              if (downloadedFile.path.endsWith('.pdf')) {
                Get.put(FileViewerPageController(file: downloadedFile));
                Navigator.push(
                  context,
                  CupertinoPageRoute(
                    builder: (context) => FileViewerPage(),
                  ),
                );
              }
            }
          },
          child: Padding(
            padding: EdgeInsets.all(16.0.w),
            child: Text(
              'Loading Plan',
            ),
          ),
        ),
      ]),
    );
  }

  Widget _buildShipmentTimeLine() {
    return Container(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.only(bottom: 16.h),
              child: Text(
                'Activity Timeline',
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            Container(
              height: 300.h,
              width: double.infinity,
              child: ListView.builder(
                itemCount:
                    detailsshipmentPageController.carData.timeline?.length,
                itemBuilder: (context, index) {
                  final item =
                      detailsshipmentPageController.carData.timeline?[index];
                  final iconName =
                      detailsshipmentPageController.extractIconName(item.icon);
                  final iconData =
                      detailsshipmentPageController.getIconData(iconName);
                  final backgroundColor =
                      detailsshipmentPageController.parseColor(item.color);

                  bool isRight = index.isEven;

                  return Padding(
                    padding:
                        EdgeInsets.symmetric(vertical: 4.h, horizontal: 16.w),
                    child: IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        textDirection: TextDirection.rtl,
                        children: [
                          Expanded(
                            child: isRight
                                ? Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.title,
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      if (item.body != null)
                                        Padding(
                                          padding: EdgeInsets.only(top: 8.h),
                                          child: Text(
                                            item.body!,
                                            style: TextStyle(fontSize: 14.sp),
                                            maxLines: null,
                                            overflow: TextOverflow.visible,
                                          ),
                                        ),
                                      Padding(
                                        padding: EdgeInsets.only(top: 8.h),
                                        child: Text(
                                          item.createDate.toString(),
                                          style: TextStyle(
                                            fontSize: 12.sp,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                : SizedBox.shrink(),
                          ),
                          SizedBox(width: 8.w),
                          SizedBox(
                            width: 40.w,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Container(
                                  padding: EdgeInsets.all(8.w),
                                  decoration: BoxDecoration(
                                    color: backgroundColor,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    iconData,
                                    color: Colors.white,
                                    size: 20.w,
                                  ),
                                ),
                                if (index !=
                                    (detailsshipmentPageController
                                                .carData.timeline?.length ??
                                            0) -
                                        1)
                                  Container(
                                    width: 2.w,
                                    height: 40.h,
                                    color: backgroundColor,
                                  ),
                              ],
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Expanded(
                            child: !isRight
                                ? Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.title,
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      if (item.body != null)
                                        Padding(
                                          padding: EdgeInsets.only(top: 8.h),
                                          child: Text(
                                            item.body!,
                                            style: TextStyle(fontSize: 14.sp),
                                            maxLines: null,
                                            overflow: TextOverflow.visible,
                                          ),
                                        ),
                                      Padding(
                                        padding: EdgeInsets.only(top: 8.h),
                                        child: Text(
                                          item.createDate.toString(),
                                          style: TextStyle(
                                            fontSize: 12.sp,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                : SizedBox.shrink(),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfo(String label, String value) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('$label',
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold)),
            SizedBox(
              width: 5.w,
            ),
            Expanded(
              child: Align(
                alignment: Alignment.centerRight,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Text('$value', style: TextStyle(fontSize: 14.sp)),
                      SizedBox(
                        width: 5.w,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        Divider(color: AppColors.primaryColor),
      ],
    );
  }

  Widget TimelineTile({
    required String status,
    required String date,
    required bool isFirst,
    required bool isLast,
    required bool isActive,
    required int index,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                status,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              SizedBox(height: 5.h),
              Text(
                date,
                style: TextStyle(
                  fontSize: 12.sp,
                ),
              ),
              SizedBox(height: 20.h),
            ],
          ),
          Column(
            children: [
              if (!isFirst)
                Container(
                  width: 2.w,
                  height: 20.h,
                  color: isActive
                      ? CupertinoColors.activeBlue
                      : CupertinoColors.systemGrey,
                ),
              Container(
                width: 20.w,
                height: 20.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isActive
                      ? CupertinoColors.activeBlue
                      : CupertinoColors.systemGrey,
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2.w,
                    color: isActive &&
                            index <
                                detailsshipmentPageController.currentStep.value
                        ? CupertinoColors.activeBlue
                        : CupertinoColors.systemGrey,
                  ),
                ),
            ],
          ),
          SizedBox(width: 10.w),
        ],
      ),
    );
  }
}
