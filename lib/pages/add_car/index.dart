import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:ishipuserapp/pages/add_car/vin_popup.dart';

import '../../res/app_colors.dart';
import '../../widgets/appbar/simple_appbar.dart';
import '../../widgets/appbar/simple_appbar1.dart';
import 'controller.dart';

class AddCarPage extends StatelessWidget {
  final AddCarPageController addCarPageController =
      Get.put(AddCarPageController());

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: null,
      child: SingleChildScrollView(
        child: Column(
          children: [
            SimpleAppBar1(title: 'Add Car'.obs),
            // Stepper (1, 2, 3, 4)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildStep(context, '1', 'BASIC INFO', true),
                  _buildStep(context, '2', 'COND. REPORT', false),
                  _buildStep(context, '3', 'LOCATION', false),
                  _buildStep(context, '4', 'SUMMARY', false),
                ],
              ),
            ),
            // Title
            Obx(() => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    '${addCarPageController.year.value} ${addCarPageController.make.value} ${addCarPageController.model.value} ${addCarPageController.color.value}',
                    style: TextStyle(
                        fontSize: 16.sp, fontWeight: FontWeight.bold),
                  ),
                )),
            SizedBox(height: 16),
            // VIN Field
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Obx(() => CupertinoTextField(
                    onTap: () {
                      _showVinPopup(context); // فتح Pop-up عند النقر
                    },
                    placeholder: 'VIN*',
                    controller: TextEditingController(
                        text: addCarPageController.vin.value),
                    readOnly: true, // لمنع الكتابة مباشرة
                    suffix: Icon(CupertinoIcons.qrcode),
                    decoration: BoxDecoration(
                      border: Border.all(color: CupertinoColors.systemGrey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  )),
            ),
            SizedBox(height: 16),
            // Vehicle Information
            _buildDropdownField('Year*', addCarPageController.year.value),
            _buildDropdownField('Make*', addCarPageController.make.value),
            _buildDropdownField('Model*', addCarPageController.model.value),
            _buildDropdownField('Color*', addCarPageController.color.value),
            SizedBox(height: 16),
            // Add Photos/Video
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: CupertinoButton(
                child: Text('Add Photos* / Video'),
                onPressed: () {},
              ),
            ),
            // Placeholder for Car Image
            Container(
              height: 150,
              margin: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: CupertinoColors.systemBlue,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(child: Text('Car Image Placeholder')),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep(
      BuildContext context, String step, String label, bool active) {
    return Column(
      children: [
        CircleAvatar(
          radius: 15,
          backgroundColor:
              active ? CupertinoColors.activeBlue : CupertinoColors.systemGrey,
          child: Text(step, style: TextStyle(color: CupertinoColors.white)),
        ),
        SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 10.sp)),
      ],
    );
  }

  Widget _buildDropdownField(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Row(
            children: [
              Text(value, style: TextStyle(color: CupertinoColors.systemGrey)),
              Icon(CupertinoIcons.chevron_down, size: 16),
            ],
          ),
        ],
      ),
    );
  }

  // Pop-up لإدخال VIN
  void _showVinPopup(BuildContext context) {
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => VinPopup(),
    );
  }
}
