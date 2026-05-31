import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ishipuserapp/pages/shipment_details/index.dart';

import '../../data/repositories/inventory_repository.dart';
import '../../res/app_colors.dart';
import '../../routes.dart';
import '../../widgets/appbar/simple_appbar.dart';
import '../../widgets/appbar/simple_appbar1.dart';
import '../inventory_details/controller.dart';
import '../inventory_details/index.dart';
import '../shipment_details/controller.dart';
import 'controller.dart';

class ShipmentPage extends StatelessWidget {
  final ShipmentPageController shipmentPageController =
      Get.put(ShipmentPageController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (shipmentPageController.loading.value) {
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
            child: LayoutBuilder(builder: (context, constraints) {
              if (shipmentPageController.shipmentResponse!.result!.length ==
                  0) {
                return SingleChildScrollView(
                  child: Column(
                    children: [
                      Obx(() {
                return   SimpleAppBar1(
                          title:
                          'TOTAL Shipment (${shipmentPageController.shipmentResponseLength.value})'
                              .obs,
                          leading: true,
                        );}
                      ),
                      _buildSearchBar(),
                      SizedBox(
                        height: 250.h,
                      ),
                      Container(
                          child: Center(
                              child: Text("Not Found Shipment",
                                  style: TextStyle(
                                      fontSize: 18.sp,
                                      color: AppColors.primaryColor,
                                      fontWeight: FontWeight.bold)))),
                    ],
                  ),
                );
              } else {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Obx(() {
                  return  SimpleAppBar1(
                        title:
                        'TOTAL Shipment (${shipmentPageController.shipmentResponseLength.value})'
                            .obs,
                        leading: true,
                      );}
                    ),
                    _buildSearchBar(),
                    Expanded(
                      child: Obx(() {
                        return ListView.builder(
                          controller: shipmentPageController.scrollController,
                          itemCount: shipmentPageController
                                  .shipmentResponse!.result!.length +
                              (shipmentPageController.isLoadingMore.value
                                  ? 1
                                  : 0),
                          itemBuilder: (context, index) {
                            if (index ==
                                    shipmentPageController
                                        .shipmentResponse!.result!.length &&
                                shipmentPageController.isLoadingMore.value) {
                              return Center(
                                  child: CircularProgressIndicator(
                                color: AppColors.primaryColor,
                              ));
                            }
                            final car = shipmentPageController
                                .shipmentResponse!.result[index];
                            return GestureDetector(
                              onTap: () {
                                Get.delete<DetailsShipmentPageController>();
                                Get.put(DetailsShipmentPageController(
                                    carId: car.id.toString()));
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => DetailsShipmentPage(),
                                  ),
                                );
                              },
                              child: Container(
                                width: double.infinity,
                                margin: EdgeInsets.symmetric(
                                    horizontal: 5.w, vertical: 5.h),
                                decoration: BoxDecoration(
                                  color: CupertinoColors.white,
                                  borderRadius: BorderRadius.circular(10.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.5),
                                      spreadRadius: 2.r,
                                      blurRadius: 5.r,
                                      offset: Offset(0, 3.h),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Column(
                                      children: [
                                        Container(
                                            child: Icon(
                                                CupertinoIcons.car_detailed,
                                                color: AppColors.buttonColor,
                                                size: 90.sp)),
                                        Container(
                                          width: 100.w,
                                          padding: EdgeInsets.symmetric(
                                              vertical: 8.h, horizontal: 10.w),
                                          decoration: BoxDecoration(
                                            color: shipmentPageController
                                                .getStatusColor(car
                                                    .status!.value!
                                                    .toLowerCase()),
                                            borderRadius: BorderRadius.only(
                                                bottomLeft:
                                                    Radius.circular(10.r)),
                                          ),
                                          child: Column(
                                            children: [
                                              Text('${car.status!.value}',
                                                  textAlign: TextAlign.center,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                      fontSize: 13.sp,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.black45)),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Center(
                                        child: Container(
                                          margin: EdgeInsets.only(left: 10.w),
                                          height: 200.h,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: [
                                              Text('SH: ${car.idRefNum}',
                                                  style: TextStyle(
                                                      fontSize: 16.sp,
                                                      color: Colors.black45)),
                                              SizedBox(height: 0.h),
                                              Text('BKG: ${car.booking}',
                                                  style: TextStyle(
                                                      fontSize: 16.sp,
                                                      color: Colors.black45)),
                                              Text('CTR: ${car.number}',
                                                  style: TextStyle(
                                                      fontSize: 16.sp,
                                                      color: Colors.black45)),
                                              Text('SSL: ${car.carrier}',
                                                  style: TextStyle(
                                                      fontSize: 16.sp,
                                                      color: Colors.black45)),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Center(
                                        child: Container(
                                          height: 200.h,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: [
                                              Text('POL: ${car.portOfOrigin}',
                                                  style: TextStyle(
                                                      fontSize: 16.sp,
                                                      color: Colors.black45)),
                                              Text(
                                                  'POD: ${car.portOfDestination}',
                                                  style: TextStyle(
                                                      fontSize: 16.sp,
                                                      color: Colors.black45)),
                                              Text(
                                                  'ETD: ${car.departureDay?.year}:${car.departureDay?.month.toString().padLeft(2, '0')}:${car.departureDay?.day.toString().padLeft(2, '0')}',
                                                  style: TextStyle(
                                                      fontSize: 16.sp,
                                                      color: Colors.black45)),
                                              Text(
                                                  'ETA: ${car.arrivalDay?.year}:${car.arrivalDay?.month.toString().padLeft(2, '0')}:${car.arrivalDay?.day.toString().padLeft(2, '0')}',
                                                  style: TextStyle(
                                                      fontSize: 16.sp,
                                                      color: Colors.black45)),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      }),
                    ),
                  ],
                );
              }
            }));
      }
    });
  }

  Widget _buildInfoBox(String? value, String? color) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(10.w),
          decoration: BoxDecoration(
            color: shipmentPageController.hexToColor(color!),
            borderRadius: BorderRadius.circular(5.0.r),
          ),
          child: Center(
            child: Text(
              value!,
              style: TextStyle(fontSize: 14.sp),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
        child: Row(
          children: [
            Expanded(
              child: Container(
                height: 50.h,
                padding: EdgeInsets.symmetric(horizontal: 5.w),
                decoration: BoxDecoration(
                  color: AppColors.greyColor,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: CupertinoTextField(
                  placeholder:
                      "Search by Container #, Shipment #, POL, POD, etc.",
                  controller: TextEditingController(
                      text: shipmentPageController.searchQuery.value),
                  placeholderStyle:
                      TextStyle(color: Colors.black54, fontSize: 13.sp),
                  style: TextStyle(color: Colors.black, fontSize: 16.sp),
                  textInputAction: TextInputAction.search,
                  decoration: BoxDecoration(color: Colors.transparent),
                  onChanged: (query) {
                    shipmentPageController.searchQuery.value = query;
                    shipmentPageController.isSearch = false;
                  },
                  onSubmitted: (query) {
                    shipmentPageController.searchQuery.value = query;
                    shipmentPageController.isSearch = true;
                    shipmentPageController.pageSearch = 0;
                    shipmentPageController.page = 0;
                    if (query.isEmpty) shipmentPageController.isSearch = false;
                    shipmentPageController.fetchShipment();
                  },
                ),
              ),
            ),
            SizedBox(width: 10.w),
            IconButton(
                onPressed: () {
                  shipmentPageController.pageSearch = 0;
                  shipmentPageController.page = 0;
                  if (shipmentPageController.searchQuery.value.isEmpty)
                    shipmentPageController.isSearch = false;
                  else
                    shipmentPageController.isSearch = true;
                  shipmentPageController.fetchShipment();
                },
                icon: Icon(
                  CupertinoIcons.search,
                  color: AppColors.blackColor,
                  size: 25.sp,
                )),
          ],
        ),
      ),
    );
  }
}
