import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:marquee/marquee.dart';

import '../../pages/home/controller.dart';
import '../../res/app_colors.dart';
import '../../res/styles.dart';
import 'drawer/drawerController.dart';

class SimpleAppBar1 extends StatelessWidget implements ObstructingPreferredSizeWidget {
  final RxString? title;
  bool? isSearchinginWareHouse = false;
  bool? isSearchingContainer = false;
  bool? isSearchingDraft = false;
  bool? isSearchingDispatched = false;
  bool? isSearchingpreparedLoading = false;
  final Widget? trailing;
  final bool? leading;
  final bool? changeMiddle;
  final bool? searchContainer;
  final bool? searchInWareHouse;

  SimpleAppBar1({
    Key? key,
    required this.title,
    this.trailing,
    this.leading,
    this.changeMiddle,
    this.searchContainer,
    this.searchInWareHouse,
    this.isSearchinginWareHouse,
    this.isSearchingContainer,
    this.isSearchingDraft,
    this.isSearchingDispatched,
    this.isSearchingpreparedLoading,
  }) : super(key: key);

  late CustomDrawerController customDrawerController = Get.put(CustomDrawerController());
  late HomePageController homePageController = Get.put(HomePageController());

  @override
  Widget build(BuildContext context) {
    final double statusBarHeight = MediaQuery.of(context).padding.top;
    final double appBarHeight = 44.h;

    return Container(
      height: statusBarHeight + appBarHeight,
      decoration: BoxDecoration(
        color: CupertinoTheme.of(context).primaryColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 4,
            offset: Offset(0, 2),
          )
        ],
      ),
      padding: EdgeInsets.only(top: statusBarHeight, left: 10.w, right: 10.w),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
             Navigator.of(context).canPop()==true
                ? CupertinoNavigationBarBackButton(
               color: CupertinoColors.white,
               onPressed: () {
                 Navigator.pop(context);
               },
             )
                 :leading == null
            ?Container()
                 :CupertinoNavigationBarBackButton(
               color: CupertinoColors.white,
               onPressed: () {
                 homePageController.goToHome();
               },
             )
            ,
            Expanded(
              child: Center(
                child: (changeMiddle == null)
                    ? Obx(() {
                  return title!.value.length > 25
                      ? Marquee(
                    text: title!.value, style: Styles.label0,
                    //scrollAxis: Axis.horizontal,
                    //crossAxisAlignment: CrossAxisAlignment.center,
                    blankSpace: 20.0, // المسافة بين النصوص المتكررة
                    velocity: 35.0, // سرعة التمرير
                    pauseAfterRound:
                    Duration(seconds: 2), // توقف بعد كل دورة
                    startPadding: 0.0, // مسافة البداية
                    accelerationDuration:
                    Duration(seconds: 1), // مدة التسارع
                    accelerationCurve: Curves.linear, // منحنى التسارع
                    decelerationDuration:
                    Duration(milliseconds: 500), // مدة التباطؤ
                    decelerationCurve: Curves.easeOut, // منحنى التباطؤ
                  )
                      : Text(title!.value, style: Styles.label0);
                })
                    : _buildSearchField(),
              ),
            ),
            trailing ?? SizedBox(width: 0.w),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchField() {
    return isSearchinginWareHouse == true ||
        isSearchingContainer == true ||
        isSearchingpreparedLoading == true ||
        isSearchingDispatched == true ||
        isSearchingDraft == true
        ? CupertinoTextField(
      placeholder: 'Search...',
      textInputAction: TextInputAction.search,
      onChanged: (query) {},
      onSubmitted: (query) {},
      style: TextStyle(color: AppColors.buttonColor),
    )
        : SizedBox.shrink();
  }

  @override
  Size get preferredSize => Size.fromHeight(44.h);

  @override
  bool shouldFullyObstruct(BuildContext context) => true;
}
