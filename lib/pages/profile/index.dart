import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../res/app_colors.dart';
import '../../routes.dart';
import '../../widgets/appbar/simple_appbar.dart';
import '../../widgets/appbar/simple_appbar1.dart';

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: null,
      child: Column(
        children: [
          SimpleAppBar1(title: 'Profile'.obs),
          ListView(
            children: [
              CupertinoListTile(
                title: 'Account Information',
                onPressed: () {
                  Get.toNamed(Pages.PersonalInfo.value);
                },
              ),
              CupertinoListTile(
                title: 'Change Password',
                onPressed: () {
                  Get.toNamed(Pages.ForgetPassword.value);
                },
              ),
              CupertinoListTile(
                title: 'Membership Information',
                onPressed: () {},
              ),
              CupertinoListTile(
                title: 'Shipping and Documents',
                onPressed: () {},
              ),
              CupertinoListTile(
                title: 'Payment Methods',
                onPressed: () {},
              ),
              CupertinoListTile(
                title: 'Delete Account',
                titleColor: AppColors.primaryColor,
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CupertinoListTile extends StatelessWidget {
  final String title;
  final Color titleColor;
  final void Function() onPressed;

  const CupertinoListTile({
    required this.title,
    this.titleColor = CupertinoColors.black,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      onPressed: () => onPressed!(),
      padding: EdgeInsets.zero,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 25.h, horizontal: 16.w),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: CupertinoColors.separator,
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(color: titleColor, fontSize: 20.sp),
            ),
            Icon(
              CupertinoIcons.right_chevron,
              color: CupertinoColors.inactiveGray,
            ),
          ],
        ),
      ),
    );
  }
}
