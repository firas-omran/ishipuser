import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../res/app_colors.dart';
import '../../widgets/appbar/simple_appbar.dart';
import '../../widgets/appbar/simple_appbar1.dart';

class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: null,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SimpleAppBar1(title: 'Setting'.obs),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'AHMED NASOUH SHOMAN',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 20),
              _buildInfoRow('Copart Account:', 'Premier Membership'),
              _buildInfoRow('Member Number:', '658622'),
              _buildInfoRow(
                  'Vehicle Titles Issued to:', 'MIDAN AL SHAM USED CARS'),
              _buildInfoRow('Physical Address Line 1:',
                  'AL SAJA\'A INDUSTRIAL, EMIRATES'),
              _buildInfoRow('Physical Address Line 2:', ''),
              _buildInfoRow('Country:', 'United Arab Emirates'),
              _buildInfoRow('Town/City:', 'SHARHAH'),
              _buildInfoRow('State/Province:', 'UE'),
              _buildInfoRow(
                  'Mailing Address Line 1:', '19508 WHISPERING HOLLOW CT'),
              _buildInfoRow('Mailing Country:', 'United States'),
              SizedBox(height: 20),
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

  Widget _buildInfoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 15),
          ),
          Text(
            value,
            style: TextStyle(fontSize: 20),
          ),
        ],
      ),
    );
  }
}
