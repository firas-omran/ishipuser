import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ishipuserapp/res/app_colors.dart';

class CupertinoDropdownFieldWithSearch extends StatelessWidget {
  final String label;
  final dynamic? value;

  //RxMap<dynamic, String> options = <dynamic, String>{}.obs;
  final RxMap<dynamic, String>? options;
  final ValueChanged<dynamic>? onChanged;
  final Future Function()? onPressed;
  final Rx<String?>? errorField;

  CupertinoDropdownFieldWithSearch({
    required this.label,
    required this.value,
    required this.options,
    this.onChanged,
    this.errorField,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() => Column(
          children: [
            // Show error message if it exists
            if (errorField != null && errorField!.value != null)
              SizedBox(
                height: 15.h,
                child: Text(
                  errorField!.value!,
                  style: TextStyle(color: Colors.red, fontSize: 10.sp),
                ),
              ),
            CupertinoFormRow(
              prefix: Text(
                label,
                style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.bold),
              ),
              child: CupertinoButton(
                padding: EdgeInsets.all(5.0.r),
                onPressed: () async {
                  _showActionSheet(context);
                  if (options!.isEmpty) await onPressed!();
                },
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal, // Horizontal scroll
                  child: IntrinsicWidth(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Icon(
                          CupertinoIcons
                              .chevron_down_circle, // Add your desired Cupertino icon
                          color: AppColors.primaryColor
                              .withOpacity(0.7), // Optional: icon color
                        ),
                        SizedBox(
                          width: 5.w,
                        ),
                        value == null
                            ? Text('Select $label',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13.sp,
                                    color: AppColors.buttonColor))
                            : (options!.isEmpty ||
                                    options!.value[value] == null)
                                ? Text(value.toString(),
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13.sp,
                                        color: AppColors.buttonColor))
                                : Obx(() {
                                    return Text(options!.value[value]!,
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 13.sp,
                                            color: AppColors.buttonColor));
                                  }),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ));
  }

  void _showActionSheet(BuildContext context) {
    TextEditingController searchController = TextEditingController();
    RxList<dynamic> filteredOptions = options!.keys.toList().obs;
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => Obx(() {
        if (options!.isEmpty) {
          return CupertinoActionSheet(
            title: Text(
              'Loading...',
              style: TextStyle(fontSize: 13.sp, color: AppColors.primaryColor),
            ),
            actions: [
              Center(
                child: CupertinoActivityIndicator(
                  color: AppColors.primaryColor,
                  radius: 15.0.r,
                ),
              ),
            ],
            cancelButton: CupertinoActionSheetAction(
              isDefaultAction: true,
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Cancel',
                  style: TextStyle(
                      color: AppColors.primaryColor, fontSize: 14.sp)),
            ),
          );
        } else {
          return CupertinoActionSheet(
            title: Column(
              children: [
                Text(
                  'Select $label',
                  style:
                      TextStyle(fontSize: 13.sp, color: AppColors.primaryColor),
                ),
                SizedBox(height: 10.h),
                CupertinoTextField(
                  controller: searchController,
                  placeholder: 'Search...',
                  onChanged: (query) {
                    filteredOptions.value = options!.keys
                        .where((key) => options![key]!
                            .toLowerCase()
                            .contains(query.toLowerCase()))
                        .toList();
                  },
                ),
              ],
            ),
            actions: [
              SizedBox(
                height: 600.h, // Adjust height based on your needs
                child: SingleChildScrollView(
                  child: Column(
                    children: filteredOptions.isEmpty
                        ? options!.value?.keys.map((option) {
                              return Container(
                                color: Colors.white,
                                child: CupertinoActionSheetAction(
                                  onPressed: () {
                                    Navigator.pop(
                                        context); // Close the action sheet
                                    if (onChanged != null) {
                                      onChanged!(option);
                                    }
                                  },
                                  child: Text(
                                    options![option]!,
                                    style: TextStyle(
                                        color: AppColors.buttonColor,
                                        fontSize: 14.sp),
                                  ),
                                ),
                              );
                            }).toList() ??
                            []
                        : filteredOptions.map((option) {
                            return Container(
                              color: Colors.white,
                              child: CupertinoActionSheetAction(
                                onPressed: () {
                                  Navigator.pop(
                                      context); // Close the action sheet
                                  if (onChanged != null) {
                                    onChanged!(option);
                                  }
                                },
                                child: Text(
                                  options![option]!,
                                  style: TextStyle(
                                      color: AppColors.buttonColor,
                                      fontSize: 14.sp),
                                ),
                              ),
                            );
                          }).toList(),
                  ),
                ),
              ),
            ],
            cancelButton: CupertinoActionSheetAction(
              isDefaultAction: true,
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Cancel',
                  style: TextStyle(
                      color: AppColors.primaryColor, fontSize: 16.sp)),
            ),
          );
        }
      }),
    );
  }
}
