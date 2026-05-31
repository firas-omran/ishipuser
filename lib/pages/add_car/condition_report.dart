import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import 'index.dart';

class ConditionReportController extends GetxController {
  var transmissionAutomatic = true.obs;
  var brakesOperational = true.obs;
  var checkEngineLights = true.obs;
  var airBagLight = true.obs;
  var caSmogCertificate = true.obs;
  var catalyticConverter = true.obs;
  var notes = ''.obs;
}

class ConditionReportPage extends StatelessWidget {
  final ConditionReportController controller =
      Get.put(ConditionReportController());
  //final BasicInfoController basicController = Get.find(); // للوصول إلى currentStep

  ConditionReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Cond. Report'),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Obx(() => _buildProgressIndicator(context)),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('2019 LEXUS RX 450H BA BEIGE',
                      style: CupertinoTheme.of(context)
                          .textTheme
                          .navTitleTextStyle),
                  const SizedBox(height: 10),
                  _buildOption('Transmission is Automatic',
                      controller.transmissionAutomatic),
                  _buildOption(
                      'Brakes Operational', controller.brakesOperational),
                  _buildOption('Check Engine Lights are on',
                      controller.checkEngineLights),
                  _buildOption('Air Bag Light on', controller.airBagLight),
                  _buildOption('CA Smog certificate on Hand',
                      controller.caSmogCertificate),
                  _buildOption('Catalytic Converter Present',
                      controller.catalyticConverter),
                  const SizedBox(height: 10),
                  Text('Add GoGo Condition Report Notes'),
                  CupertinoTextField(
                    placeholder: 'Add notes here... Max of 200 characters',
                    maxLength: 200,
                    controller:
                        TextEditingController(text: controller.notes.value),
                    onChanged: (value) => controller.notes.value = value,
                  ),
                  const SizedBox(height: 20),
                  CupertinoButton.filled(
                    child: const Text('Save and Continue'),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressIndicator(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(4, (index) {
          final step = index + 1;
          //final isActive = basicController.currentStep.value >= step;
          return Expanded(
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    if (step == 1) {
                      //Get.off(() => BasicInfoPage());
                      //basicController.currentStep.value = 1;
                    }
                  },
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      //color: isActive ? CupertinoColors.activeBlue : CupertinoColors.systemGrey,
                    ),
                    child: Center(
                      child: Text(
                        '$step',
                        style: TextStyle(
                          //color: isActive ? CupertinoColors.white : CupertinoColors.black,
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
                      //color: isActive ? CupertinoColors.activeBlue : CupertinoColors.systemGrey,
                    ),
                  ),
              ],
            ),
          );
        }),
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
            children: {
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
}
