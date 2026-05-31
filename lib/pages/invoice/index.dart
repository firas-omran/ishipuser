import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ishipuserapp/pages/invoice_details/controller.dart';
import 'package:ishipuserapp/pages/invoice_details/index.dart';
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

class InvoicePage extends StatelessWidget {
  final InvoicePageController invoicePageController =
      Get.put(InvoicePageController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (invoicePageController.loading.value) {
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
              if (invoicePageController.invoiceResponse!.result!.list!.length ==
                  0) {
                return SingleChildScrollView(
                  child: Column(
                    children: [
                      Obx(() {
                return  SimpleAppBar1(
                          title:
                          'TOTAL INVOICE (${invoicePageController.invoiceResponseLength.value})'
                              .obs,
                          leading: true,
                        );}
                      ),
                      _buildSearchBar(),
                      _buildInvoicesInfo(
                          invoicePageController
                              .invoiceResponse!.result!.openInvoices,
                          invoicePageController
                              .invoiceResponse!.result!.closedInvoices),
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
                  return SimpleAppBar1(
                        title:
                        'TOTAL INVOICE (${invoicePageController.invoiceResponseLength.value})'
                            .obs,
                        leading: true,
                      );}
                    ),
                    _buildSearchBar(),
                    Expanded(
                      child: Obx(() {
                        return ListView.builder(
                          controller: invoicePageController.scrollController,
                          itemCount: invoicePageController
                                  .invoiceResponse!.result!.list.length +
                              (invoicePageController.isLoadingMore.value
                                  ? 1
                                  : 0),
                          itemBuilder: (context, index) {
                            if (index ==
                                    invoicePageController
                                        .invoiceResponse!.result!.list.length &&
                                invoicePageController.isLoadingMore.value) {
                              return Column(
                                children: [
                                  Center(
                                      child: CircularProgressIndicator(
                                    color: AppColors.primaryColor,
                                  )),
                                ],
                              );
                            }
                            final car = invoicePageController
                                .invoiceResponse!.result!.list[index];
                            return Column(
                              children: [
                                index == 0
                                    ? _buildInvoicesInfo(
                                        invoicePageController.invoiceResponse!
                                            .result!.openInvoices,
                                        invoicePageController.invoiceResponse!
                                            .result!.closedInvoices)
                                    : Container(),
                                GestureDetector(
                                  onTap: () {
                                    Get.delete<DetailsInvoicePageController>();
                                    Get.put(DetailsInvoicePageController(
                                        invoiceId: car.id.toString()));
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            DetailsInvoicePage(),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    padding: EdgeInsets.only(left: 10.w),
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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Expanded(
                                          flex: 1,
                                          child: Center(
                                            child: Container(
                                              height: 200.h,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceEvenly,
                                                children: [
                                                  Text(
                                                      '${car.invoiceDate!.year}:${car.invoiceDate!.month.toString().padLeft(2, '0')}:${car.invoiceDate!.day.toString().padLeft(2, '0')}',
                                                      style: TextStyle(
                                                          fontSize: 16.sp,
                                                          color:
                                                              Colors.black45)),
                                                  SizedBox(height: 0.h),
                                                  _buildInvoicesShow(
                                                      "INVOICE #: ",
                                                      car.id.toString()),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 0.w,
                                        ),
                                        car.shipment != null
                                            ? Expanded(
                                                flex: 1,
                                                child: Center(
                                                  child: Container(
                                                    height: 200.h,
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceEvenly,
                                                      children: [
                                                        _buildInvoicesShow(
                                                            "SH: ",
                                                            car.shipment!
                                                                .idRefNum
                                                                .toString()),
                                                        SizedBox(height: 0.h),
                                                        _buildInvoicesShow(
                                                            "BKG: ",
                                                            car.shipment!
                                                                .booking
                                                                .toString()),
                                                        _buildInvoicesShow(
                                                            "CTR: ",
                                                            car.shipment!.number
                                                                .toString()),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              )
                                            : SizedBox(),
                                        SizedBox(
                                          width: 0.w,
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
                                                    MainAxisAlignment
                                                        .spaceEvenly,
                                                children: [
                                                  _buildInvoicesShow(
                                                      "TOTAL AMT: ",
                                                      car.total.toString()),
                                                  _buildInvoicesShow(
                                                      "BALANCE DUE: ",
                                                      car.balance.toString()),
                                                  _buildInfoBox(
                                                      car.status?.value,
                                                      car.status?.color),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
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
            color: invoicePageController.hexToColor(color!),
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
                  placeholder: "Search by invoice #",
                  controller: TextEditingController(
                      text: invoicePageController.searchQuery.value),
                  placeholderStyle:
                      TextStyle(color: Colors.black54, fontSize: 13.sp),
                  style: TextStyle(color: Colors.black, fontSize: 16.sp),
                  textInputAction: TextInputAction.search,
                  decoration: BoxDecoration(color: Colors.transparent),
                  onChanged: (query) {
                    invoicePageController.searchQuery.value = query;
                    invoicePageController.isSearch = false;
                  },
                  onSubmitted: (query) {
                    invoicePageController.searchQuery.value = query;
                    invoicePageController.isSearch = true;
                    invoicePageController.pageSearch = 0;
                    invoicePageController.page = 0;
                    if (query.isEmpty) invoicePageController.isSearch = false;
                    invoicePageController.fetchInvoice();
                  },
                ),
              ),
            ),
            SizedBox(width: 10.w),
            IconButton(
              onPressed: () {
                invoicePageController.pageSearch = 0;
                invoicePageController.page = 0;
                if (invoicePageController.searchQuery.value.isEmpty) {
                  invoicePageController.isSearch = false;
                } else {
                  invoicePageController.isSearch = true;
                }
                invoicePageController.fetchInvoice();
              },
              icon: Icon(
                CupertinoIcons.search,
                color: AppColors.blackColor,
                size: 25.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInvoicesInfo(int? openInvoices, int? closedInvoices) {
    return Container(
      margin: EdgeInsets.all(10.w),
      padding: EdgeInsets.all(15.0.w),
      decoration: BoxDecoration(
        color: AppColors.cardDarkColor,
        border: Border.all(
          color: Colors.white,
          width: 2.0.w,
        ),
        borderRadius: BorderRadius.circular(10.0.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /*
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  '\$${2230}',
                  style: TextStyle(
                      fontSize: 20.0.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.whiteColor),
                ),
                SizedBox(
                  height: 10.h,
                ),
                Text('OVERDUE',
                    style:
                    TextStyle(fontSize: 12.0.sp, color: AppColors.whiteColor)),
              ],
            ),
            SizedBox(
              width: 5.w,
            ),
            */
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  openInvoices != null ? openInvoices.toString() : '0',
                  style: TextStyle(
                      fontSize: 20.0.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.whiteColor),
                ),
                SizedBox(
                  height: 10.h,
                ),
                Text('OPEN INVOICES',
                    style: TextStyle(
                        fontSize: 12.0.sp, color: AppColors.whiteColor)),
              ],
            ),
            SizedBox(
              width: 5.w,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  closedInvoices != null ? closedInvoices.toString() : '0',
                  style: TextStyle(
                      fontSize: 20.0.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.whiteColor),
                ),
                SizedBox(
                  height: 10.h,
                ),
                Text('CLOSE INVOICES',
                    style: TextStyle(
                        fontSize: 12.0.sp, color: AppColors.whiteColor)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInvoicesShow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 16.sp,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              child: Text(
                value,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.black45,
                ),
                maxLines: null,
                overflow: TextOverflow.visible,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
