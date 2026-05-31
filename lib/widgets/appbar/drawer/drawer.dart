import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ishipuserapp/res/app_colors.dart';

import '../../../controllers/app_controller.dart';
import '../../../routes.dart';
import 'drawerController.dart';

class CustomDrawer extends StatelessWidget {
  CustomDrawer({Key? key}) : super(key: key);
  final CustomDrawerController customDrawerController = Get.find();
  final AppController appController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(Get.context!).size.width * 0.7,
      height: MediaQuery.of(Get.context!).size.height,
      color: CupertinoColors.systemGrey6,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Replacing DrawerHeader with Cupertino-styled header
          Container(
            padding: EdgeInsets.all(20.h),
            color: AppColors.primaryColor,
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(
                  appController.userManager.imageUser!,
                  // Optional: You can add width, height, and other properties
                  width: 20.w,
                  height: 20.h,
                  fit: BoxFit
                      .cover, // How the image should be fit in the container
                  loadingBuilder: (BuildContext context, Widget child,
                      ImageChunkEvent? loadingProgress) {
                    if (loadingProgress == null) {
                      return child;
                    } else {
                      return Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                                  (loadingProgress.expectedTotalBytes ?? 1)
                              : null,
                        ),
                      );
                    }
                  },
                ),
                SizedBox(height: 10.h),
                Text(
                  appController.userManager.firstName! +
                      " " +
                      appController.userManager.lastName!,
                  style: TextStyle(
                    color: CupertinoColors.white,
                    fontSize: 14.sp,
                  ),
                ),
              ],
            ),
          ),
          CupertinoListTile(
            leading: Icon(
              CupertinoIcons.home,
              color: AppColors.buttonColor,
              size: 20.sp,
            ),
            title: Text(
              'Home',
              style: TextStyle(
                  color: AppColors.buttonColor,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold),
            ),
            onTap: () {
              customDrawerController.closeDrawer();
            },
          ),
          CupertinoListTile(
            leading: Icon(
              CupertinoIcons.person,
              color: AppColors.buttonColor,
              size: 20.sp,
            ),
            title: Text(
              'Profile',
              style: TextStyle(
                  color: AppColors.buttonColor,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold),
            ),
            onTap: () {
              Get.toNamed(Pages.Profile.value);
              customDrawerController.closeDrawer();
            },
          ),
        ],
      ),
    );
  }
}
