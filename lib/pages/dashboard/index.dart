import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ishipuserapp/data/models/inventory/inventory_details_resp.dart';

import '../../data/repositories/inventory_repository.dart';
import '../../res/app_colors.dart';
import '../../routes.dart';
import '../../widgets/appbar/simple_appbar.dart';
import '../../widgets/appbar/simple_appbar1.dart';
import '../../widgets/appbar/trailing.dart';
import '../Car/controller.dart';
import '../Car/index.dart';
import '../inventory/index.dart';
import '../inventory/controller.dart';
import '../inventory_details/controller.dart';
import '../inventory_details/index.dart';
import '../shipment/controller.dart';
import 'controller.dart';

class DashboardPage extends StatelessWidget {
  final DashboardPageController dashboardPageController =
      Get.put(DashboardPageController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (dashboardPageController.loading.value) {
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
          child: Column(
            children: [
              SimpleAppBar1(
                title: 'IShip'.obs,
                trailing: traling(
                  title: 'Sign Out',
                  onPressed: () async {
                    dashboardPageController.logout();
                  },
                ),
              ),
              Obx(() {
                if (dashboardPageController.memosResponseLength != 0) {
                  return Container(
                    padding: EdgeInsets.only(bottom: 8.h),
                    margin: EdgeInsets.all(8.h),
                    height: 175.h,
                    decoration: BoxDecoration(
                      color: AppColors.whiteColor,
                      border: Border.all(
                        color: Colors.grey, // Border color
                        width: 1.0, // Border width
                      ),
                      borderRadius: BorderRadius.circular(
                          10.r), // Optional: rounded corners
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5), // Shadow color
                          spreadRadius: 2.r, // Shadow spread
                          blurRadius: 5.r, // Shadow blur
                          offset: Offset(0, 3.h), // Shadow offset
                        ),
                      ],
                    ),
                    child: SingleChildScrollView(
                      child: ListView.builder(
                        shrinkWrap:
                            true, // Ensure ListView takes only the space it needs
                        physics:
                            NeverScrollableScrollPhysics(), // Disable ListView's own scrolling
                        itemCount: dashboardPageController
                            .memosResponse!.result!.length,
                        itemBuilder: (context, index) {
                          final memo = dashboardPageController
                              .memosResponse!.result![index];
                          return GestureDetector(
                            onTap: () {
                              _showMemoDetails(context, memo);
                            },
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 8.h, vertical: 5.w),
                              child: Container(
                                child: Card(
                                  color: dashboardPageController.hexToColor(
                                      dashboardPageController
                                          .memosColorsResponse![memo.color]!
                                          .lightColor),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 50.w,
                                        height: 50.h,
                                        child: Icon(
                                          dashboardPageController
                                              .getIconFromString(
                                                  dashboardPageController
                                                      .memosColorsResponse![
                                                          memo.color]!
                                                      .icons),
                                          color: Colors.black,
                                          size: 30.r,
                                        ),
                                      ),
                                      // النص والتاريخ
                                      Expanded(
                                        child: Padding(
                                          padding: EdgeInsets.all(8.0.w),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'From: ${memo.showStartDate!.year.toString() + "-" + memo.showStartDate!.month.toString().padLeft(2, '0') + "-" + memo.showStartDate!.day.toString().padLeft(2, '0')}',
                                                style: TextStyle(
                                                    fontSize: 12.sp,
                                                    color: Colors.grey),
                                              ),
                                              Html(
                                                data: memo.subject!,
                                                style: {
                                                  "h3": Style(
                                                    fontSize: FontSize(20.sp),
                                                    fontWeight:
                                                        FontWeight.bold,
                                                  ),
                                                },
                                              ),
                                              Text(
                                                'End: ${memo.showEndDate!.year.toString() + "-" + memo.showEndDate!.month.toString().padLeft(2, '0') + "-" + memo.showEndDate!.day.toString().padLeft(2, '0')}',
                                                style: TextStyle(
                                                    fontSize: 12.sp,
                                                    color: Colors.grey),
                                              ),
                                              SizedBox(height: 4),
                                              Text(
                                                memo.showOption!.value!,
                                                style: TextStyle(
                                                    fontSize: 12.sp,
                                                    color: Colors.red),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),

                                      Column(
                                        children: [
                                          Container(
                                            child: Text(memo.status!),
                                            margin:
                                                EdgeInsets.only(right: 10.w),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                          /*return Column(
                              children: [
                                GestureDetector(
                                  onTap: () {},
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
                                            child: Text(memo.type!)
                                        ),
                                        SizedBox(width: 5.w,),
                                        Expanded(
                                            child: Text(memo.subject!)
                                        ),
                                        SizedBox(width: 5.w,),
                                        Expanded(
                                            child: Text(memo.startDate!.toString())
                                        ),
                                        SizedBox(width: 5.w,),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            );*/
                        },
                      ),
                    ),
                  );
                } else {
                  return SizedBox.shrink();
                }
              }),
              _buildSearchBar(),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(3.w),
                  child: GridView.count(
                    crossAxisCount: 2,
                    childAspectRatio: 1.1,
                    children: dashboardPageController.statusCount
                            ?.asMap()
                            .entries
                            .map((entry) {
                          final statusCountItem = entry.value;
                          final config = dashboardPageController.statusConfig[
                                  statusCountItem.status.toString()] ??
                              {"number": ''};
                          return _buildStatusCard(
                            context,
                            dashboardPageController.getIconFromString(
                                statusCountItem.icon.toString()),
                            statusCountItem.status.toString(),
                            dashboardPageController
                                .hexToColor(statusCountItem.color),
                            statusCountItem.count.toString(),
                            config["number"],
                          );
                        }).toList() ??
                        [],
                  ),
                ),
              ),
            ],
          ),
        );
      }
    });
  }

  Widget _buildStatusCard(BuildContext context, IconData icon, String title,
      Color color, String count, int status) {
    return CupertinoButton(
      onPressed: () {
        Get.delete<InventoryPageController>();
        Get.delete<CarPageController>();
        Get.delete<ShipmentPageController>();
        Navigator.of(context, rootNavigator: false).pushNamed(
          "/car_page",
          arguments: status,
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 22),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(2, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: color,
                    )),
              ],
            ),
            SizedBox(height: 10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(count,
                    style: TextStyle(
                      fontSize: 24.sp,
                      color: CupertinoColors.black,
                      fontWeight: FontWeight.bold,
                    )),
                Icon(icon, size: 28.sp, color: color),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGridItem(BuildContext context, IconData icon, String title,
      String count, int status) {
    return Container(
      width: 300.w,
      height: 200.h,
      child: CupertinoButton(
        padding: EdgeInsets.all(0.0.w),
        onPressed: () {
          Get.delete<InventoryPageController>();
          Get.delete<CarPageController>();
          Get.delete<ShipmentPageController>();
          Navigator.of(context, rootNavigator: false).pushNamed(
            "/car_page",
            arguments: status,
          );
        },
        child: Card(
          color: AppColors.cardDarkColor,
          elevation: 15.r,
          child: Container(
            width: 300.w,
            height: 200.h,
            decoration: BoxDecoration(
              color: AppColors.cardDarkColor,
              borderRadius: BorderRadius.circular(15.0.r),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 75.sp, color: AppColors.primaryColor),
                SizedBox(height: 8.h),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style:
                      TextStyle(fontSize: 14.sp, color: AppColors.whiteColor),
                ),
                SizedBox(height: 8.h),
                Text(
                  count,
                  textAlign: TextAlign.center,
                  style:
                      TextStyle(fontSize: 14.sp, color: AppColors.whiteColor),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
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
                placeholder: "Search by VIN, Container, etc.",
                placeholderStyle:
                    TextStyle(color: Colors.black54, fontSize: 13.sp),
                style: TextStyle(color: Colors.black, fontSize: 16.sp),
                decoration: BoxDecoration(color: Colors.transparent),
                textInputAction: TextInputAction.search,
              ),
            ),
          ),
          SizedBox(width: 10.w),
          Icon(CupertinoIcons.search, color: AppColors.blackColor),
        ],
      ),
    );
  }

  void _showMemoDetails(BuildContext context, dynamic memo) {
    try {
      showCupertinoModalPopup(
        context: context,
        builder: (context) => CupertinoPopupSurface(
          child: Container(
            height: MediaQuery.of(context).size.height * 0.7,
            padding: EdgeInsets.all(16.0.w),
            color: dashboardPageController.hexToColor(dashboardPageController
                .memosColorsResponse![memo.color]!.lightColor),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Subject:',
                      style: TextStyle(
                          fontSize: 16.sp, fontWeight: FontWeight.bold),
                    ),
                    Expanded(
                      child: Text(
                        memo.subject!
                            .replaceAll(RegExp(r'<[^>]*>|&[^;]+;'), ''),
                        style: TextStyle(
                            fontSize: 16.sp, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.end,
                      ),
                    ),
                  ],
                ),
                Divider(color: AppColors.primaryColor),
                SizedBox(height: 5.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'ID:',
                      style: TextStyle(
                          fontSize: 14.sp, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      memo.id.toString(),
                      style: TextStyle(fontSize: 14.sp),
                      textAlign: TextAlign.end,
                    ),
                  ],
                ),
                Divider(color: AppColors.primaryColor),
                SizedBox(height: 5.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Type:',
                      style: TextStyle(
                          fontSize: 14.sp, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      memo.type,
                      style: TextStyle(fontSize: 14.sp),
                      textAlign: TextAlign.end,
                    ),
                  ],
                ),
                Divider(color: AppColors.primaryColor),
                SizedBox(height: 5.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Color:',
                      style: TextStyle(
                          fontSize: 14.sp, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      memo.color,
                      style: TextStyle(fontSize: 14.sp),
                      textAlign: TextAlign.end,
                    ),
                  ],
                ),
                Divider(color: AppColors.primaryColor),
                SizedBox(height: 5.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Start Date:',
                      style: TextStyle(
                          fontSize: 14.sp, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '${memo.startDate.year}-${memo.startDate.month.toString().padLeft(2, '0')}-${memo.startDate.day.toString().padLeft(2, '0')}',
                      style: TextStyle(fontSize: 14.sp),
                      textAlign: TextAlign.end,
                    ),
                  ],
                ),
                Divider(color: AppColors.primaryColor),
                SizedBox(height: 5.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'End Date:',
                      style: TextStyle(
                          fontSize: 14.sp, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      memo.endDate != null
                          ? '${memo.endDate.year}-${memo.endDate.month.toString().padLeft(2, '0')}-${memo.endDate.day.toString().padLeft(2, '0')}'
                          : 'N/A',
                      style: TextStyle(fontSize: 14.sp),
                      textAlign: TextAlign.end,
                    ),
                  ],
                ),
                Divider(color: AppColors.primaryColor),
                SizedBox(height: 5.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Show Start Date:',
                      style: TextStyle(
                          fontSize: 14.sp, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '${memo.showStartDate.year}-${memo.showStartDate.month.toString().padLeft(2, '0')}-${memo.showStartDate.day.toString().padLeft(2, '0')}',
                      style: TextStyle(fontSize: 14.sp),
                      textAlign: TextAlign.end,
                    ),
                  ],
                ),
                Divider(color: AppColors.primaryColor),
                SizedBox(height: 5.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Show End Date:',
                      style: TextStyle(
                          fontSize: 14.sp, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '${memo.showEndDate.year}-${memo.showEndDate.month.toString().padLeft(2, '0')}-${memo.showEndDate.day.toString().padLeft(2, '0')}',
                      style: TextStyle(fontSize: 14.sp),
                      textAlign: TextAlign.end,
                    ),
                  ],
                ),
                Divider(color: AppColors.primaryColor),
                SizedBox(height: 5.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Show Option:',
                      style: TextStyle(
                          fontSize: 14.sp, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '${memo.showOption!.value} (${memo.showOption!.color})',
                      style: TextStyle(fontSize: 14.sp),
                      textAlign: TextAlign.end,
                    ),
                  ],
                ),
                Divider(color: AppColors.primaryColor),
                SizedBox(height: 5.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Status:',
                      style: TextStyle(
                          fontSize: 14.sp, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      memo.status,
                      style: TextStyle(fontSize: 14.sp),
                      textAlign: TextAlign.end,
                    ),
                  ],
                ),
                Divider(color: AppColors.primaryColor),
                SizedBox(height: 10.h),
                Expanded(
                  child: SingleChildScrollView(
                    child: Html(
                      data: memo.body!,
                      style: {
                        "p": Style(
                          fontSize: FontSize(14.sp),
                          alignment: Alignment.centerLeft,
                          textAlign: TextAlign.left,
                        ),
                        "span": Style(
                          fontSize: FontSize(14.sp),
                          alignment: Alignment.centerLeft,
                          textAlign: TextAlign.left,
                        ),
                        "table": Style(
                          width: Width(MediaQuery.of(context).size.width * 0.8),
                          alignment: Alignment.centerLeft,
                          textAlign: TextAlign.left,
                        ),
                        "th": Style(
                          backgroundColor: Color.fromRGBO(141, 208, 150, 0.9),
                          textAlign: TextAlign.center,
                          alignment: Alignment.center,
                          border: Border(
                            bottom: BorderSide(
                              color: Color.fromRGBO(255, 255, 255, 0.9),
                              width: 2,
                            ),
                          ),
                        ),
                        "td": Style(
                          alignment: Alignment.centerLeft,
                          textAlign: TextAlign.left,
                          border: Border(
                            bottom: BorderSide(
                              color: Color.fromRGBO(141, 220, 158, 0.9),
                              width: 2,
                            ),
                          ),
                        ),
                      },
                    ),
                  ),
                ),
                Center(
                  child: CupertinoButton(
                    child: Text('Cancel',
                        style: TextStyle(
                            color: AppColors.primaryColor, fontSize: 18.sp)),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    } catch (e) {
      print("Error showing dialog: $e");
    }
  }
}
