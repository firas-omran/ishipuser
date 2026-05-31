import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../res/app_colors.dart';
import '../../../res/styles.dart';
import '../../../widgets/appbar/simple_appbar1.dart';
import 'controller.dart';

class ContactInfoRegisterPage extends StatelessWidget {
  final ContactInfoRegisterPageController controller = Get.put(ContactInfoRegisterPageController());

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
              SimpleAppBar1(title: 'Company Register'.obs),
              Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _buildField('Company Name', controller.companyNameController),
                    _buildField('Country', controller.countryController),
                    _buildField('Phone', controller.phoneController, keyboardType: TextInputType.phone),
                    _buildField('First Name', controller.firstNameController),
                    _buildField('Last Name', controller.lastNameController),
                    _buildField('State', controller.stateController),
                    _buildField('City', controller.cityController),
                    _buildField('ZIP', controller.zipController, keyboardType: TextInputType.number),
                    _buildField('Fax', controller.faxController, keyboardType: TextInputType.phone),
                    _buildField('Address', controller.addressController),
                    SizedBox(height: 30.h),
                    SizedBox(
                      height: 50.h,
                      width: 400.w,
                      child: CupertinoButton(
                        color: AppColors.primaryColor,
                        onPressed: controller.submit,
                        child: Text('Submit',
                            style: TextStyle(color: CupertinoColors.white, fontSize: 18.sp)),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Text(
                        "Back to Register",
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

  Widget _buildField(String label, TextEditingController controller, {TextInputType keyboardType = TextInputType.text}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 10.h),
        CupertinoTextField(
          controller: controller,
          keyboardType: keyboardType,
          placeholder: label,
          placeholderStyle: TextStyle(color: AppColors.whiteColor.withOpacity(0.7), fontSize: 16.sp),
          padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.whiteColor),
            borderRadius: BorderRadius.circular(8.0.r),
          ),
          style: TextStyle(color: AppColors.whiteColor),
        ),
      ],
    );
  }
}
