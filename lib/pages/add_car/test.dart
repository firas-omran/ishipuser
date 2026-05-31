import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'dart:async';

class BasicInfoController extends GetxController {
  var vin = ''.obs;
  var year = '2019'.obs;
  var make = 'LEXUS'.obs;
  var model = 'RX 450H BA'.obs;
  var color = 'BEIGE'.obs;
  var currentStep = 1.obs; // لتتبع المرحلة الحالية

  // بيانات Cond. Report
  var transmissionAutomatic = true.obs;
  var brakesOperational = true.obs;
  var checkEngineLights = true.obs;
  var airBagLight = true.obs;
  var caSmogCertificate = true.obs;
  var catalyticConverter = true.obs;
  var notes = ''.obs;
}

class BasicInfoPage extends StatelessWidget {
  final BasicInfoController controller = Get.put(BasicInfoController());

  BasicInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Condition Report'),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Obx(() => _buildCircularStepIndicator(context)), // استخدام Obx هنا
            Expanded(
              child: Obx(() {
                switch (controller.currentStep.value) {
                  case 1:
                    return _buildBasicInfoContent(context);
                  case 2:
                    return _buildConditionReportContent(context);
                  case 3:
                    return _buildLocationContent(context);
                  case 4:
                    return _buildSummaryContent(context);
                  default:
                    return _buildBasicInfoContent(context);
                }
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCircularStepIndicator(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(4, (index) {
          final step = index + 1;
          final isActive = controller.currentStep.value == step;
          final isCompleted = controller.currentStep.value > step;
          return Expanded(
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    controller.currentStep.value = step; // تحديث المرحلة
                  },
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isActive
                          ? CupertinoColors.activeBlue
                          : isCompleted
                              ? CupertinoColors.activeGreen
                              : CupertinoColors.systemGrey,
                      border: Border.all(
                        color: isActive
                            ? CupertinoColors.activeBlue
                            : CupertinoColors.systemGrey,
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        '$step',
                        style: TextStyle(
                          color: isActive || isCompleted
                              ? CupertinoColors.white
                              : CupertinoColors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                if (step < 4)
                  Expanded(
                    child: Container(
                      height: 2,
                      color: isCompleted || isActive
                          ? CupertinoColors.activeBlue
                          : CupertinoColors.systemGrey,
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildBasicInfoContent(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('2019 LEXUS RX 450H BA BEIGE',
              style: CupertinoTheme.of(context).textTheme.navTitleTextStyle),
          const SizedBox(height: 10),
          CupertinoTextField(
            placeholder: 'VIN',
            controller: TextEditingController(text: controller.vin.value),
            onTap: () {
              _showVinPopup(context);
            },
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: Text('Year*: ${controller.year.value}')),
              Expanded(child: Text('Make*: ${controller.make.value}')),
            ],
          ),
          Row(
            children: [
              Expanded(child: Text('Model*: ${controller.model.value}')),
              Expanded(child: Text('Color*: ${controller.color.value}')),
            ],
          ),
          const SizedBox(height: 20),
          CupertinoButton.filled(
            child: const Text('Save and Continue'),
            onPressed: () {
              controller.currentStep.value = 2; // الانتقال إلى المرحلة التالية
            },
          ),
        ],
      ),
    );
  }

  Widget _buildConditionReportContent(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('2019 LEXUS RX 450H BA BEIGE',
              style: CupertinoTheme.of(context).textTheme.navTitleTextStyle),
          const SizedBox(height: 10),
          _buildOption(
              'Transmission is Automatic', controller.transmissionAutomatic),
          _buildOption('Brakes Operational', controller.brakesOperational),
          _buildOption(
              'Check Engine Lights are on', controller.checkEngineLights),
          _buildOption('Air Bag Light on', controller.airBagLight),
          _buildOption(
              'CA Smog certificate on Hand', controller.caSmogCertificate),
          _buildOption(
              'Catalytic Converter Present', controller.catalyticConverter),
          const SizedBox(height: 10),
          Text('Add GoGo Condition Report Notes'),
          CupertinoTextField(
            placeholder: 'Add notes here... Max of 200 characters',
            maxLength: 200,
            controller: TextEditingController(text: controller.notes.value),
            onChanged: (value) => controller.notes.value = value,
          ),
          const SizedBox(height: 20),
          CupertinoButton.filled(
            child: const Text('Save and Continue'),
            onPressed: () {
              controller.currentStep.value = 3; // الانتقال إلى المرحلة التالية
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLocationContent(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Center(
        child: Text('Location Content Here',
            style: CupertinoTheme.of(context).textTheme.navTitleTextStyle),
      ),
    );
  }

  Widget _buildSummaryContent(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Center(
        child: Text('Summary Content Here',
            style: CupertinoTheme.of(context).textTheme.navTitleTextStyle),
      ),
    );
  }

  Widget _buildOption(String title, RxBool value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Expanded(child: Text(title)),
          CupertinoSegmentedControl<bool>(
            children: const {
              true: Text('Yes'),
              false: Text('No'),
              //null: Text('N/A'),
            },
            onValueChanged: (bool? newValue) {
              if (newValue != null) value.value = newValue;
            },
            groupValue: value.value,
          ),
        ],
      ),
    );
  }

  void _showVinPopup(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Scan or Enter VIN'),
        content: Column(
          children: [
            CupertinoButton(
              child: const Text('Turn On Scanner'),
              onPressed: () => {},
            ),
            CupertinoTextField(
              placeholder: 'VIN',
              controller: TextEditingController(text: controller.vin.value),
              onChanged: (value) => controller.vin.value = value,
            ),
          ],
        ),
        actions: [
          CupertinoDialogAction(
            child: const Text('Close'),
            onPressed: () => Navigator.pop(context),
          ),
          CupertinoDialogAction(
            child: const Text('Decode'),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
