import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../res/app_colors.dart';
import '../../widgets/appbar/simple_appbar.dart';
import '../../widgets/appbar/simple_appbar1.dart';
import 'controller.dart';

class PersonalInfoPage extends StatelessWidget {
  final PersonalInfoPageController personalInfoPageController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (personalInfoPageController.loading.value) {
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
          navigationBar: null,
          child: Padding(
            padding: EdgeInsets.all(16.0.h),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SimpleAppBar1(title: 'Personal Information'.obs),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.network(
                        personalInfoPageController
                            .personalInfoResponse!.result!.image!,
                        // Optional: You can add width, height, and other properties
                        width: 50.w,
                        height: 50.h,
                        fit: BoxFit.cover,
                        // How the image should be fit in the container
                        loadingBuilder: (BuildContext context, Widget child,
                            ImageChunkEvent? loadingProgress) {
                          if (loadingProgress == null) {
                            return child;
                          } else {
                            return Center(
                              child: CircularProgressIndicator(
                                value: loadingProgress.expectedTotalBytes !=
                                        null
                                    ? loadingProgress.cumulativeBytesLoaded /
                                        (loadingProgress.expectedTotalBytes ??
                                            1)
                                    : null,
                              ),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        personalInfoPageController
                                .personalInfoResponse!.result!.firstName! +
                            " " +
                            personalInfoPageController
                                .personalInfoResponse!.result!.lastName!,
                        style: TextStyle(
                            fontSize: 24.sp, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  _buildInfoRow(
                      'Member Number:',
                      personalInfoPageController!
                          .personalInfoResponse!.result!.phone!),
                  _buildInfoRow(
                      'Member Email:',
                      personalInfoPageController!
                          .personalInfoResponse!.result!.email!),
                  _buildInfoRow(
                      'Member Address:',
                      personalInfoPageController!
                          .personalInfoResponse!.result!.address!),
                  SizedBox(height: 20.h),
                  Text(
                    'If you would like to edit your physical address please contact',
                    style: TextStyle(color: AppColors.greyColor),
                  ),
                  GestureDetector(
                    onTap: () {
                      // Handle contact action
                    },
                    child: Text(
                      'Member License Department',
                      style: TextStyle(
                          color: CupertinoColors.activeBlue,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }
    });
  }

  Widget _buildInfoRow(String title, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 15.sp),
          ),
          Text(
            value,
            style: TextStyle(fontSize: 20.sp),
          ),
        ],
      ),
    );
  }
}
