import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../controllers/app_controller.dart';
import '../../../res/app_colors.dart';
import '../../../res/app_images.dart';
import '../../../res/styles.dart';
import '../../../widgets/appbar/simple_appbar1.dart';
import 'controller.dart';

class RegisterPage extends StatelessWidget {
  final RegisterPageController controller = Get.put(RegisterPageController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.loading.value) {
        return CupertinoPageScaffold(
          child: Center(
            child: CupertinoActivityIndicator(
              color: AppColors.primaryColor,
              radius: 15.r,
            ),
          ),
        );
      }

      return CupertinoPageScaffold(
        backgroundColor: AppColors.backgroundDarkColor,
        navigationBar: null,
        child: SingleChildScrollView(
          child: Column(
            children: [
              SimpleAppBar1(title: 'Register'.obs),
              Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 8.h),
                    Container(
                      width: 300.w,
                      height: 200.h,
                      decoration: BoxDecoration(
                        border: Border.all(width: 0),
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

                    /// EMAIL
                    _buildInputField(
                      label: 'Email',
                      controller: controller.emailController,
                      errorText: controller.emailError,
                    ),
                    SizedBox(height: 10.h),

                    /// USERNAME
                    _buildInputField(
                      label: 'Username',
                      controller: controller.usernameController,
                      errorText: controller.usernameError,
                    ),
                    SizedBox(height: 10.h),

                    /// PASSWORD
                    _buildInputField(
                      label: 'Password',
                      controller: controller.passwordController,
                      errorText: controller.passwordError,
                      obscure: true,
                      visible: controller.isPasswordVisible,
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Password must contain uppercase, lowercase, symbol, number",
                        style: TextStyle(
                            fontSize: 12.sp,
                            color: AppColors.whiteColor.withOpacity(0.5)),
                      ),
                    ),
                    SizedBox(height: 10.h),

                    /// REPEAT PASSWORD
                    Obx(() => _buildInputField(
                      label: 'Repeat Password',
                      controller: controller.repeatPasswordController,
                      errorText: controller.repeatPasswordError,
                      obscure: true,
                      borderColor: controller.repeatPasswordError.value!.isNotEmpty
                          ? AppColors.secondaryColor
                          : controller.passwordsMatch.value
                          ? CupertinoColors.activeGreen
                          : AppColors.whiteColor,
                      toggle: controller.toggleRepeatPasswordVisibility,
                      visible: controller.isRepeatPasswordVisible,
                    )),
                    SizedBox(height: 30.h),

                    /// REGISTER BUTTON
                    SizedBox(
                      height: 50.h,
                      width: 400.w,
                      child: CupertinoButton(
                        color: AppColors.primaryColor,
                        onPressed: controller.register,
                        child: Text('Register',
                            style: TextStyle(
                                color: CupertinoColors.white,
                                fontSize: 18.sp)),
                      ),
                    ),
                    SizedBox(height: 20.h),

                    /// BACK TO LOGIN
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Text(
                        "Already have an account? Login",
                        style: Styles.label1.copyWith(
                          decoration: TextDecoration.underline,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    required Rx<String?> errorText,
    bool obscure = false,
    VoidCallback? toggle,
    RxBool? visible,
    Color? borderColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Obx(() => errorText.value!.isNotEmpty
            ? Text(
          errorText.value!,
          style:
          TextStyle(color: AppColors.secondaryColor, fontSize: 13.sp),
        )
            : SizedBox.shrink()),
        SizedBox(height: 4.h),
        CupertinoTextField(
          controller: controller,
          obscureText: obscure ? !(visible?.value ?? false) : false,
          placeholder: label,
          placeholderStyle: TextStyle(
              color: AppColors.whiteColor.withOpacity(0.7),
              fontSize: 16.sp),
          padding:
          EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
          suffix: obscure
              ? GestureDetector(
            onTap: toggle,
            child: Padding(
              padding: EdgeInsets.all(8.0.r),
              child: Icon(
                (visible?.value ?? false)
                    ? CupertinoIcons.eye
                    : CupertinoIcons.eye_slash,
                color: AppColors.whiteColor,
                size: 25.r,
              ),
            ),
          )
              : null,
          decoration: BoxDecoration(
            border: Border.all(color: borderColor ?? AppColors.whiteColor),
            borderRadius: BorderRadius.circular(8.0.r),
          ),
          style: TextStyle(color: AppColors.whiteColor),
        )
      ],
    );
  }
}
