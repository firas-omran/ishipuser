import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../controllers/app_controller.dart';
import '../../res/app_colors.dart';
import '../../res/app_images.dart';
import '../../res/styles.dart';
import '../../widgets/appbar/simple_appbar.dart';
import '../../widgets/appbar/simple_appbar1.dart';
import '../register/base/index.dart';
import 'controller.dart';

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final LoginPageController loginPageController = Get.find();

    return Obx(() {
      if (loginPageController.loading.value) {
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
          backgroundColor: AppColors.backgroundDarkColor,
          navigationBar: null,
          child: SingleChildScrollView(
            child: Column(
              children: [

                SimpleAppBar1(title: 'Sign In'.obs),
                Container(
                  child: Padding(
                    padding: EdgeInsets.all(16.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: 8.h),
                        Container(
                          width: 300.w,
                          height: 200.h,
                          decoration: BoxDecoration(
                            border: Border.all(
                              width: 0,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              AppImages.logoPng,
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                        SizedBox(height: 30.h),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              child: Text(
                                loginPageController.emailError.value!,
                                style: TextStyle(
                                    color: AppColors.secondaryColor,
                                    fontSize: 13.sp),
                              ),
                            ),
                            Container(
                              height: 50.h,
                              width: 400.w,
                              child: CupertinoTextField(
                                placeholder: 'Email',
                                placeholderStyle: TextStyle(
                                    color: AppColors.whiteColor.withOpacity(0.7),
                                    fontSize: 16.sp),
                                controller: loginPageController.emailController,
                                onChanged: (value) {
                                  if (loginPageController.emailError != null &&
                                      value.isNotEmpty) {
                                    loginPageController.emailError.value = '';
                                  }
                                },
                                padding: EdgeInsets.symmetric(
                                    vertical: 12.h, horizontal: 16.w),
                                decoration: BoxDecoration(
                                  border: Border.all(color: AppColors.whiteColor),
                                  borderRadius: BorderRadius.circular(8.0.r),
                                ),
                                style: TextStyle(color: AppColors.whiteColor),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10.h),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              child: Text(
                                loginPageController.passwordError.value!,
                                style: TextStyle(
                                    color: AppColors.secondaryColor,
                                    fontSize: 13.sp),
                              ),
                            ),
                            Stack(
                              alignment: Alignment.centerRight,
                              children: [
                                Obx(
                                  () => Container(
                                    height: 50.h,
                                    width: 400.w,
                                    child: CupertinoTextField(
                                      obscureText: !loginPageController
                                          .isPasswordVisible.value,
                                      onChanged: (value) {
                                        if (loginPageController.passwordError !=
                                                null &&
                                            value.isNotEmpty) {
                                          loginPageController.passwordError.value =
                                              '';
                                        }
                                      },
                                      placeholder: 'Password',
                                      placeholderStyle: TextStyle(
                                          color:
                                              AppColors.whiteColor.withOpacity(0.7),
                                          fontSize: 16.sp), // لون النص الافتراضي
                                      controller:
                                          loginPageController.passwordController,
                                      padding: EdgeInsets.symmetric(
                                          vertical: 12.h, horizontal: 16.0.w),
                                      suffix: GestureDetector(
                                        onTap: loginPageController
                                            .togglePasswordVisibility,
                                        child: Padding(
                                          padding: EdgeInsets.all(8.0.r),
                                          child: Icon(
                                            loginPageController
                                                    .isPasswordVisible.value
                                                ? CupertinoIcons.eye
                                                : CupertinoIcons.eye_slash,
                                            color: AppColors.whiteColor,
                                            size: 25.r,
                                          ),
                                        ),
                                      ),
                                      decoration: BoxDecoration(
                                        border:
                                            Border.all(color: AppColors.whiteColor),
                                        borderRadius: BorderRadius.circular(8.0.r),
                                      ),
                                      style: TextStyle(color: AppColors.whiteColor),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 30.h),
                        Container(
                          height: 50.h,
                          width: 400.w,
                          child: CupertinoButton(
                            color: AppColors.primaryColor,
                            onPressed: () {
                              if (loginPageController.validateForm()) {
                                loginPageController.login();
                              } else {
                                appController.showMessage('Please fill all fields');
                              }
                            },
                            child: Text('Login',
                                style: TextStyle(
                                    color: CupertinoColors.white, fontSize: 18.sp)),
                          ),
                        ),
                        SizedBox(height: 20.h),
                        Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                //Get.to(() => ForgetPasswordPage());

                              },
                              child: Text(
                                "Forget password?",
                                style: Styles.label1.copyWith(
                                  decoration: TextDecoration.underline,
                                  color: AppColors.primaryColor,
                                ),
                              ),
                            ),
                            SizedBox(height: 16.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Don't have an account? ",
                                  style: Styles.label1.copyWith(
                                    color: AppColors.whiteColor,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Get.to(() => RegisterPage());
                                    //Get.to(() => ContactInfoRegisterPage());

                                  },
                                  child: Text(
                                    "Register",
                                    style: Styles.label1.copyWith(
                                      color: AppColors.primaryColor,
                                      fontWeight: FontWeight.bold,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }
    });
  }
}
