import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:marquee/marquee.dart';

import '../../pages/home/controller.dart';
import '../../res/app_colors.dart';
import '../../res/styles.dart';
import 'drawer/drawerController.dart';

class SimpleAppBar extends StatelessWidget
    implements ObstructingPreferredSizeWidget {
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

  SimpleAppBar(
      {Key? key,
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
      this.isSearchingpreparedLoading})
      : super(key: key);

  late CustomDrawerController customDrawerController =
      Get.put(CustomDrawerController());
  late HomePageController homePageController = Get.put(HomePageController());

  @override
  Widget build(BuildContext context) {
    return CupertinoNavigationBar(
        transitionBetweenRoutes: false,
        key: UniqueKey(),
        middle: (changeMiddle == null)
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
            : isSearchinginWareHouse == true
                ? CupertinoTextField(
                    placeholder: 'Search...',
                    //autofocus: true,
                    textInputAction: TextInputAction.search,
                    onChanged: (query) {
                      //inWareHousePageController.searchQuery.value = query;
                    },
                    onSubmitted: (query) {
                      //inWareHousePageController.searchQuery.value = query;
                      //inWareHousePageController.fetchInventory();
                    },
                    /*onChanged: (query) {
                      customSearchController.searchQuery.value = query;
                      customSearchController.searchInventory();
                    },*/
                    style: TextStyle(color: AppColors.buttonColor),
                  )
                : isSearchingContainer == true
                    ? CupertinoTextField(
                        placeholder: 'Search...',
                        //autofocus: true,
                        textInputAction: TextInputAction.search,
                        onChanged: (query) {
                          //containerPageController.searchQuery.value = query;
                        },
                        onSubmitted: (query) {
                          //containerPageController.searchQuery.value = query;
                          //containerPageController.fetchContainer();
                        },
                        /*
                    onChanged: (query) {
                      customSearchContainerController.searchQuery.value = query;
                      customSearchContainerController.searchContainer();
                    },
          */
                        style: TextStyle(color: AppColors.buttonColor),
                      )
                    : isSearchingpreparedLoading == true
                        ? CupertinoTextField(
                            placeholder: 'Search...',
                            //autofocus: true,
                            textInputAction: TextInputAction.search,
                            onChanged: (query) {
                              //preparedLoadingsPageController.searchQuery.value =query;
                            },
                            onSubmitted: (query) {
                              //preparedLoadingsPageController.searchQuery.value =query;
                              //preparedLoadingsPageController.fetchPreparedLoadingsContainer();
                            },
                            /*
                    onChanged: (query) {
                      customSearchContainerController.searchQuery.value = query;
                      customSearchContainerController.searchContainer();
                    },
          */
                            style: TextStyle(color: AppColors.buttonColor),
                          )
                        : isSearchingDispatched == true
                            ? CupertinoTextField(
                                placeholder: 'Search...',
                                //autofocus: true,
                                textInputAction: TextInputAction.search,
                                onChanged: (query) {
                                  //dispatchedPageController.searchQuery.value = query;
                                },
                                onSubmitted: (query) {
                                  //dispatchedPageController.searchQuery.value =query;
                                  //dispatchedPageController.fetchDispatchedContainer();
                                },
                                /*
                    onChanged: (query) {
                      customSearchContainerController.searchQuery.value = query;
                      customSearchContainerController.searchContainer();
                    },
          */
                                style: TextStyle(color: AppColors.buttonColor),
                              )
                            : isSearchingDraft == true
                                ? CupertinoTextField(
                                    placeholder: 'Search...',
                                    //autofocus: true,
                                    textInputAction: TextInputAction.search,
                                    onChanged: (query) {
                                      //draftPageController.searchQuery.value =query;
                                    },
                                    onSubmitted: (query) {
                                      //draftPageController.searchQuery.value =query;
                                      //draftPageController.fetchDraftContainer();
                                    },
                                    /*
                    onChanged: (query) {
                      customSearchContainerController.searchQuery.value = query;
                      customSearchContainerController.searchContainer();
                    },
          */
                                    style:
                                        TextStyle(color: AppColors.buttonColor),
                                  )
                                : Container(),
        backgroundColor: CupertinoTheme.of(context).primaryColor,
        trailing: trailing,
        leading: Navigator.of(context).canPop()
            ? CupertinoNavigationBarBackButton(
                color: CupertinoColors.white,
                onPressed: () {
                  /*if (customSearchController.isSearching.value == true)
                      customSearchController.toggleSearch();
                    if (customSearchContainerController.isSearching.value ==
                        true) customSearchContainerController.toggleSearch();
                    // Go back if possible

                     */
                  Navigator.pop(context);
                  //Get.back();
                },
              )
            : leading == null
                ? null
                : CupertinoNavigationBarBackButton(
                    color: CupertinoColors.white,
                    onPressed: () {
                      homePageController.goToHome();
                    },
                  ) // Don't show the back button if can't pop
        );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(44.h);

  @override
  bool shouldFullyObstruct(BuildContext context) {
    return true;
  }
}
