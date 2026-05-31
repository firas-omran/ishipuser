import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ishipuserapp/res/app_colors.dart';

class CupertinoDropdownField extends StatelessWidget {
  final String label;
  final bool? colorDropdown;
  final dynamic? value;

  //RxMap<dynamic, String> options = <dynamic, String>{}.obs;
  final RxMap<dynamic, String>? options;
  final ValueChanged<dynamic>? onChanged;
  final Future Function()? onPressed;
  final Rx<String?>? errorField;

  CupertinoDropdownField({
    required this.label,
    required this.value,
    required this.options,
    this.onChanged,
    this.errorField,
    this.onPressed,
    this.colorDropdown = false,
  });

  Color getColorFromName(String colorName) {
    final Map<String, Color> colorMap = {
      'red': Colors.red,
      'blue': Colors.blue,
      'green': Colors.green,
      'yellow': Colors.yellow,
      'orange': Colors.orange,
      'pink': Colors.pink,
      'purple': Colors.purple,
      'brown': Colors.brown,
      'black': Colors.black,
      'white': Colors.white,
      'grey': Colors.grey,
      'gray': Colors.grey,
      'cyan': Colors.cyan,
      'amber': Colors.amber,
      'teal': Colors.teal,
      'indigo': Colors.indigo,
      'lime': Colors.lime,
      'silver': Color(0xFFC0C0C0), // Custom Silver
      'gold': Color(0xFFFFD700), // Custom Gold
      'cream': Color(0xFFFFFDD0), // Custom Cream
      'tan': Color(0xFFD2B48C), // Custom Tan
      'charcoal': Color(0xFF36454F), // Custom Charcoal
      'burgundy': Color(0xFF800020), // Custom Burgundy
      'maroon': Color(0xFF800000), // Custom Maroon
      'beige': Color(0xFFF5F5DC), // Custom Beige
      'turquoise': Color(0xFF40E0D0), // Custom Turquoise
      '2 tone': Colors.transparent, // Placeholder for a two-tone color
    };
// Case-insensitive matching for color name
    return colorMap[colorName.toLowerCase()] ?? Colors.white; // Default to grey
  }

  @override
  Widget build(BuildContext context) {
    return Column(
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
          padding: const EdgeInsets.all(0.0),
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
                        : (options!.isEmpty || options!.value[value] == null)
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
    );
  }

  // Show CupertinoActionSheet to choose options
  void _showActionSheet(BuildContext context) {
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
                  radius: 15.0.r, // Size of the spinner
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
            title: Text(
              'Select $label',
              style: TextStyle(fontSize: 13.sp, color: AppColors.primaryColor),
            ),
            actions: options!.value?.keys.map((option) {
              return Container(
                color: Colors.white,
                //color: Color(int.parse(options!.value![option]!.toLowerCase().replaceFirst('#', '0xff'))),
                child: CupertinoActionSheetAction(
                  onPressed: () {
                    Navigator.pop(context); // Close the action sheet
                    if (onChanged != null) {
                      onChanged!(option!);
                    }
                  },
                  child: colorDropdown!
                      ? Row(
                          children: [
                            Container(
                              width: 70.w,
                              height: 30.w,
                              margin: EdgeInsets.only(right: 10.w),
                              decoration: BoxDecoration(
                                color:
                                    getColorFromName(options!.value![option]!),
                                border: Border.all(
                                    color: Colors.black,
                                    width: 1), // Optional: Add border
                                borderRadius: BorderRadius.circular(
                                    3.r), // Optional: Rounded corners
                              ),
                            ),
                            Expanded(
                              child: Text(
                                options!.value![option]!,
                                style: TextStyle(
                                    color: AppColors.buttonColor,
                                    fontSize: 12.sp),
                              ),
                            ),
                          ],
                        )
                      : Text(
                          options!.value![option]!,
                          style: TextStyle(
                              color: AppColors.buttonColor, fontSize: 16.sp),
                        ),
                ),
              );
            }).toList(),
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
