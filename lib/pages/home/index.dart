import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../res/app_colors.dart';
import '../../routes.dart';
import '../../widgets/appbar/simple_appbar.dart';
import '../../widgets/appbar/trailing.dart';
import '../inventory/index.dart';
import '../inventory/controller.dart';
import '../inventory_details/controller.dart';
import '../inventory_details/index.dart';
import 'controller.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final HomePageController homePageController = Get.put(HomePageController());

  @override
  void initState() {
    super.initState();
    homePageController.tabController = CupertinoTabController(initialIndex: 0);
    homePageController.loadPage(0);
  }

  @override
  void dispose() {
    homePageController.tabController.dispose();
    super.dispose();
  }

  void _onTabTapped(int index) {
    setState(() {
      homePageController.currentIndex.value = index;
      homePageController.tabController.index = index;
      homePageController.loadPage(index);
      if (index == 1 || index == 0) {
        homePageController.navigatorKeys[index].currentState
            ?.popUntil((route) => route.isFirst);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => Stack(
          children: [
            CupertinoTabScaffold(
              controller: homePageController.tabController,
              tabBar: CupertinoTabBar(
                backgroundColor: Colors.transparent,
                items: List.generate(
                  homePageController.nameLabelsTabBar.length,
                  (index) => BottomNavigationBarItem(
                    icon: Icon(CupertinoIcons.home, color: Colors.transparent),
                    label: "",
                  ),
                ),
              ),
              tabBuilder: (context, index) {
                return CupertinoTabView(
                  navigatorKey: homePageController.navigatorKeys[index],
                  builder: (context) {
                    return CupertinoPageScaffold(
                      child: homePageController.pages[index] ?? Container(),
                    );
                  },
                  onGenerateRoute: (RouteSettings settings) {
                    return homePageController.generateRoute(settings, index);
                  },
                );
              },
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: CustomCupertinoTabBar(
                currentIndex: homePageController.currentIndex.value,
                onTap: _onTabTapped,
                icons: [
                  CupertinoIcons.home,
                  CupertinoIcons.cube_box,
                  CupertinoIcons.create_solid,
                  //CupertinoIcons.doc_text,
                  CupertinoIcons.square_list,
                  CupertinoIcons.bell,
                ],
                labels: homePageController.nameLabelsTabBar,
              ),
            ),
          ],
        ));
  }
}

// باقي الكلاسات (CustomCupertinoTabBar، HomePage1، إلخ) تبقى كما هي
class CustomCupertinoTabBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<IconData> icons;
  final List<String> labels;

  CustomCupertinoTabBar({
    required this.currentIndex,
    required this.onTap,
    required this.icons,
    required this.labels,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70.h,
      color: AppColors.primaryColor,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(icons.length, (index) {
          bool isSelected = currentIndex == index;
          return Expanded(
            child: GestureDetector(
              onTap: () => onTap(index),
              child: Container(
                color: isSelected
                    ? AppColors.greyColor
                    : Colors.transparent, // لون الخلفية عند التحديد
                padding: EdgeInsets.symmetric(vertical: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      icons[index],
                      size: 25.sp,
                      color: Colors.white, // الأيقونات بيضاء دائمًا
                    ),
                    SizedBox(
                      height: 5.h,
                    ),
                    Text(
                      labels[index],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white, // النصوص بيضاء دائمًا
                        fontSize: 14.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

/*
class CarsPage extends StatelessWidget {
  final String data;
  CarsPage({required this.data});

  @override
  Widget build(BuildContext context) {
    print("deratlis2");
    return CupertinoPageScaffold(
      child: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Inventory Page: $data"),
              CupertinoButton(
                child: Text("عرض تفاصيل"),
                onPressed: () {
                  Navigator.of(context).pushNamed('/carDetails', arguments: "123");
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CarDetailsPage extends StatelessWidget {
  final String carId;
  CarDetailsPage({required this.carId});

  @override
  Widget build(BuildContext context) {
    print("deratlis1");
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text("تفاصيل"),
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          child: Icon(CupertinoIcons.back),
          onPressed: () {
            Navigator.of(context).pop(); // Go back to CarsPage
          },
        ),
      ),
      child: SafeArea(
        child: Center(
          child: Text("تفاصيل العنصر ID: $carId"),
        ),
      ),
    );
  }
}


class Settings1Page extends StatelessWidget {
  final String data;
  Settings1Page({required this.data});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text("Quotation Page: $data"));
  }
}

*/
