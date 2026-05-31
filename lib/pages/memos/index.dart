import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../res/app_colors.dart';
import '../../routes.dart';
import '../../widgets/appbar/simple_appbar.dart';
import '../../widgets/appbar/simple_appbar1.dart';
import 'controller.dart';
import 'package:flutter_html/flutter_html.dart';

class MemosPage extends StatelessWidget {
  final MemosPageController memosPageController =
      Get.put(MemosPageController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (memosPageController.loading.value) {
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
              if (memosPageController.memosResponse!.result!.length == 0) {
                return SingleChildScrollView(
                  child: Column(
                    children: [
                      Obx(() {
                return   SimpleAppBar1(
                          title:
                          'TOTAL Memos (${memosPageController.memosResponseLength.value})'
                              .obs,
                          leading: true,
                        );}
                      ),
                      _buildSearchBar(context),
                      SizedBox(
                        height: 250.h,
                      ),
                      Container(
                          child: Center(
                              child: Text("Not Found Memos",
                                  style: TextStyle(
                                      fontSize: 18.sp,
                                      color: AppColors.primaryColor,
                                      fontWeight: FontWeight.bold)))),
                    ],
                  ),
                );
              } else {
                return SizedBox.expand(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Obx(() {
                return SimpleAppBar1(
                          title:
                          'TOTAL Memos (${memosPageController.memosResponseLength.value})'
                              .obs,
                          leading: true,
                        );}
                      ),
                      _buildSearchBar(context),
                      Expanded(
                        child: Obx(() {
                          return ListView.builder(
                            controller: memosPageController.scrollController,
                            itemCount: memosPageController
                                    .memosResponse!.result!.length +
                                (memosPageController.isLoadingMore.value ? 1 : 0),
                            itemBuilder: (context, index) {
                              if (index ==
                                      memosPageController
                                          .memosResponse!.result!.length &&
                                  memosPageController.isLoadingMore.value) {
                                return Column(
                                  children: [
                                    Center(
                                        child: CircularProgressIndicator(
                                      color: AppColors.primaryColor,
                                    )),
                                  ],
                                );
                              }
                              final memo = memosPageController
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
                                      color: memosPageController.hexToColor(
                                          memosPageController
                                              .memosColorsResponse![memo.color]!
                                              .lightColor),
                                      child: Row(
                                        children: [
                                          // المربع الملون مع الأيقونة
                                          Container(
                                            width: 50.w,
                                            height: 50.h,
                                            child: Icon(
                                              memosPageController
                                                  .getIconFromString(
                                                      memosPageController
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
                                          // زر الحالة وأيقونات الإجراءات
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

                            },
                          );
                        }),
                      ),
                    ],
                  ),
                );
              }
            }));
      }
    });
  }

  Widget _buildSearchBar(BuildContext context) {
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
                  placeholder: "Search by memos #",
                  controller: TextEditingController(
                      text: memosPageController.searchQuery.value),
                  placeholderStyle:
                      TextStyle(color: Colors.black54, fontSize: 13.sp),
                  style: TextStyle(color: Colors.black, fontSize: 16.sp),
                  textInputAction: TextInputAction.search,
                  decoration: BoxDecoration(color: Colors.transparent),
                  onChanged: (query) {
                    memosPageController.searchQuery.value = query;
                    memosPageController.isSearch = false;
                  },
                  onSubmitted: (query) {
                    memosPageController.searchQuery.value = query;
                    memosPageController.isSearch = true;
                    memosPageController.pageSearch = 0;
                    memosPageController.page = 0;
                    if (query.isEmpty) memosPageController.isSearch = false;
                    memosPageController.fetchMemos();
                  },
                ),
              ),
            ),
            SizedBox(width: 10.w),
            IconButton(
              onPressed: () {
                memosPageController.pageSearch = 0;
                memosPageController.page = 0;
                if (memosPageController.searchQuery.value.isEmpty) {
                  memosPageController.isSearch = false;
                } else {
                  memosPageController.isSearch = true;
                }
                memosPageController.fetchMemos();
              },
              icon: Icon(
                CupertinoIcons.search,
                color: AppColors.blackColor,
                size: 25.sp,
              ),
            ),
            SizedBox(width: 10.w),
            IconButton(
              onPressed: () {
                showFilterOptions(context);
              },
              icon: Icon(
                CupertinoIcons.slider_horizontal_3, // أيقونة فلتر
                color: AppColors.blackColor,
                size: 25.sp,
              ),
            ),
          ],
        ),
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
            color: memosPageController.hexToColor(memosPageController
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
                      '${memo.startDate.year}:${memo.startDate.month.toString().padLeft(2, '0')}:${memo.startDate.day.toString().padLeft(2, '0')}',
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
                          ? '${memo.endDate.year}:${memo.endDate.month.toString().padLeft(2, '0')}:${memo.endDate.day.toString().padLeft(2, '0')}'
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
                      '${memo.showStartDate.year}:${memo.showStartDate.month.toString().padLeft(2, '0')}:${memo.showStartDate.day.toString().padLeft(2, '0')}',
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
                      '${memo.showEndDate.year}:${memo.showEndDate.month.toString().padLeft(2, '0')}:${memo.showEndDate.day.toString().padLeft(2, '0')}',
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

  void showFilterOptions(BuildContext context) {
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => CupertinoActionSheet(
        title: Text(
          'Filter Memos',
          style: TextStyle(fontSize: 13.sp, color: AppColors.primaryColor),
        ),
        actions: memosPageController.memosTypesResponse.entries.map((entry) {
          return CupertinoActionSheetAction(
            child: Text(
              entry.value,
              style: TextStyle(color: AppColors.buttonColor, fontSize: 14.sp),
            ),
            onPressed: () {
              memosPageController.typeMemo.value = entry.key.toString();
              memosPageController.page = 0;
              memosPageController.pageSearch = 0;
              memosPageController.fetchMemos();
              Navigator.pop(context);
            },
          );
        }).toList(),
        cancelButton: CupertinoActionSheetAction(
          isDefaultAction: true,
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text('Cancel',
              style: TextStyle(color: AppColors.primaryColor, fontSize: 14.sp)),
        ),
      ),
    );
  }
}
